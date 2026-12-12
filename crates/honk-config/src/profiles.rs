//! A profile is an allowlist of personal preferences, never a second runtime
//! configuration. Login, permissions, accessibility, seasons and desktop
//! integration stay with the machine. Ordinary config edits preserve this table.
use super::*;
use serde::{Deserialize, Serialize};

#[derive(Clone, Debug, PartialEq, Serialize, Deserialize)]
pub struct NamedProfile {
    pub name: String,
    custom_colors: bool,
    colors: ColorConfig,
    calm: bool,
    expressions: bool,
    moods: MoodConfig,
    interaction: InteractionConfig,
    speeds: SpeedConfig,
    mud: MudConfig,
    audio: AudioConfig,
    hourly: bool,
}

impl NamedProfile {
    pub fn capture(name: String, c: &Config) -> Self {
        Self {
            name,
            custom_colors: c.behavior.use_custom_colors,
            colors: c.colors.clone(),
            calm: c.appearance.calm_goose,
            expressions: c.appearance.expressions,
            moods: c.moods.clone(),
            interaction: c.interaction,
            speeds: c.speeds,
            mud: c.mud,
            audio: c.audio,
            hourly: c.behaviors.on_hour_double_honk,
        }
    }

    pub fn apply(&self, c: &mut Config) {
        c.behavior.use_custom_colors = self.custom_colors;
        c.colors = self.colors.clone();
        c.appearance.calm_goose = self.calm;
        c.appearance.expressions = self.expressions;
        c.moods = self.moods.clone();
        c.interaction = self.interaction;
        c.speeds = self.speeds;
        c.mud = self.mud;
        c.audio = self.audio;
        c.behaviors.on_hour_double_honk = self.hourly;
    }
}

pub enum ProfileChange {
    Add(Box<NamedProfile>),
    Rename { index: usize, name: String },
    Delete(usize),
}

impl ConfigRevision {
    fn profile_document(&self, path: &Path) -> Result<DocumentMut, ConfigError> {
        let source = editing::read_document(path)?;
        if editing::revision(source.as_deref()) != *self {
            return Err(ConfigError::Conflict);
        }
        let mut document = source
            .as_deref()
            .unwrap_or("")
            .parse::<DocumentMut>()
            .map_err(|e| ConfigError::MalformedDocument(e.to_string()))?;
        match document_version(&document).map_err(ConfigError::MalformedDocument)? {
            Some(1) => {
                migrate_v1_document(&mut document).map_err(ConfigError::MalformedDocument)?
            }
            Some(CONFIG_VERSION) => {}
            Some(found) => return Err(ConfigError::WrongVersion(found)),
            None => document["goose_config_version"] = value(i64::from(CONFIG_VERSION)),
        }
        Ok(document)
    }

    pub fn profiles(&self, path: &Path) -> Result<Vec<NamedProfile>, ConfigError> {
        let document = self.profile_document(path)?;
        profiles(&document)
    }

    pub fn change_profile(
        &self,
        path: &Path,
        change: ProfileChange,
    ) -> Result<ConfigRevision, ConfigError> {
        let target = save_target(path)?;
        let _lock = editing::lock_document(&target)?;
        let mut document = self.profile_document(&target)?;
        let current = profiles(&document)?;
        let check_name = |name: &str, except: Option<usize>| {
            let lower = name.to_lowercase();
            if name.trim().is_empty()
                || name.len() > 48
                || name.chars().any(char::is_control)
                || name.trim() != name
                || ["quiet", "everyday", "playful"].contains(&lower.as_str())
                || current
                    .iter()
                    .enumerate()
                    .any(|(i, p)| Some(i) != except && p.name.to_lowercase() == lower)
            {
                return Err(ConfigError::InvalidTarget(
                    "Choose a unique name up to 48 bytes without surrounding spaces.".into(),
                ));
            }
            Ok(())
        };
        let table = table_mut(&mut document, "profiles");
        let rows = table
            .entry("saved")
            .or_insert(Item::ArrayOfTables(toml_edit::ArrayOfTables::new()))
            .as_array_of_tables_mut()
            .ok_or(ConfigError::Conflict)?;
        match change {
            ProfileChange::Add(profile) => {
                check_name(&profile.name, None)?;
                if current.len() >= 16 {
                    return Err(ConfigError::InvalidTarget(
                        "Remove a profile before adding another.".into(),
                    ));
                }
                let mut config = Config::default();
                profile.apply(&mut config);
                config.validate()?;
                let row = toml_edit::ser::to_document(&*profile)
                    .map_err(|e| ConfigError::MalformedDocument(e.to_string()))?;
                rows.push(row.into_table());
            }
            ProfileChange::Rename { index, name } => {
                check_name(&name, Some(index))?;
                rows.get_mut(index).ok_or(ConfigError::Conflict)?["name"] = value(name);
            }
            ProfileChange::Delete(index) => {
                if index >= rows.len() {
                    return Err(ConfigError::Conflict);
                }
                rows.remove(index);
            }
        }
        let bytes = document.to_string();
        if bytes.len() > editing::MAX_DOCUMENT_BYTES as usize {
            return Err(ConfigError::InvalidTarget(
                "Configuration exceeds the editor limit.".into(),
            ));
        }
        if Self::read(&target)? != *self {
            return Err(ConfigError::Conflict);
        }
        persist_document(&target, &document)?;
        Ok(editing::revision(Some(&bytes)))
    }
}

fn profiles(doc: &DocumentMut) -> Result<Vec<NamedProfile>, ConfigError> {
    let Some(root) = doc.get("profiles") else {
        return Ok(Vec::new());
    };
    let table = root
        .as_table()
        .ok_or_else(|| ConfigError::InvalidTarget("Invalid profiles table.".into()))?;
    let Some(saved) = table.get("saved") else {
        return Ok(Vec::new());
    };
    let rows = saved
        .as_array_of_tables()
        .ok_or_else(|| ConfigError::InvalidTarget("Invalid saved profiles.".into()))?;
    if rows.len() > 16 {
        return Err(ConfigError::InvalidTarget(
            "Too many saved profiles.".into(),
        ));
    }
    rows.iter()
        .map(|row| {
            let profile: NamedProfile = toml::from_str(&DocumentMut::from(row.clone()).to_string())
                .map_err(ConfigError::Parse)?;
            if profile.name.is_empty()
                || profile.name.len() > 48
                || profile.name.chars().any(char::is_control)
            {
                return Err(ConfigError::InvalidTarget(
                    "Invalid saved profile name.".into(),
                ));
            }
            Ok(profile)
        })
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn profile_changes_are_atomic_and_never_transfer_desktop_intent() {
        let dir = tempfile::tempdir().unwrap();
        let path = dir.path().join("goose.toml");
        fs::write(
            &path,
            "# user\ngoose_config_version = 2\n[future]\nkeep = 42\n",
        )
        .unwrap();
        let original = ConfigRevision::read(&path).unwrap();
        let mut c = Config::default();
        c.audio.enabled = false;
        c.lifecycle.autostart_on_login = true;
        c.schedule.seasonal = true;
        c.appearance.reduced_motion = true;
        c.behavior.attack_randomly = true;
        let add = || ProfileChange::Add(Box::new(NamedProfile::capture("Work".into(), &c)));
        let r = original.change_profile(&path, add()).unwrap();
        assert!(original.change_profile(&path, add()).is_err());
        assert!(r.change_profile(&path, add()).is_err());
        let next = r
            .change_profile(
                &path,
                ProfileChange::Rename {
                    index: 0,
                    name: "Library".into(),
                },
            )
            .unwrap();
        let mut saved = Config::default();
        let next = saved.save_if_revision(&path, &next).unwrap();
        let profiles = next.profiles(&path).unwrap();
        assert_eq!(profiles[0].name, "Library");
        profiles[0].apply(&mut saved);
        assert!(
            !saved.audio.enabled && !saved.lifecycle.autostart_on_login && !saved.schedule.seasonal
        );
        assert!(!saved.appearance.reduced_motion && !saved.behavior.attack_randomly);
        let last = next
            .change_profile(&path, ProfileChange::Delete(0))
            .unwrap();
        assert!(last.profiles(&path).unwrap().is_empty());
        let text = fs::read_to_string(path).unwrap();
        assert!(text.contains("# user") && text.contains("keep = 42"));
    }
}
