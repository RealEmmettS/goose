# Task #r3m

Imported from Completed

- [x] **R3 — macOS packaging + lifecycle** - apple triples in cargo-dist, universal2 .app + DMG CI job (version-stamped, unsigned personal-use), macOS install/uninstall/update, hands-on Mac checklist; ADR 0017 supersedes 0013 deferral (done 2026-07-08; commit 2980cbc; tag v0.2.0 cut) #r3m
  - [x] Apple triples added to `[workspace.metadata.dist].targets`; `dist generate --check` clean (matrix is data-driven, no release.yml edit).
  - [x] `macos-packaging.yml`: workflow_run-chained universal2 .app (lipo + ad-hoc codesign) + UDZO DMG + sha256 + `gh release upload`; `package_macos_app.sh` version-stamped via HONK300_VERSION.
  - [x] macOS `install`/`uninstall`: ~/Applications/Honk300.app, 3 CLI symlinks, LaunchAgent autostart, ADR 0015-style user-content preservation; `InstallSource::MacApp`.
  - [x] macOS `update`: DMG swap (hdiutil + ditto) for app installs; shell installer otherwise; sha256-verified.
  - [x] `docs/readiness/macos-handson-checklist.md` (feeds #m16r); ADR 0017; ADR indexes backfilled; changelogs lockstep.
  - [x] Gate green (16 suites, clippy, both apple cargo checks); v0.2.0 tagged — Release + installer workflows running.
  - [x] v0.2.0 workflow chain verified: Release + macOS Packaging + Windows Installers all green; universal2 DMG + sha256 + darwin tar.xz live on the release.
