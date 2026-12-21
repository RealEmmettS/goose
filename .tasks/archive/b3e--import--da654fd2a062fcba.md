# Task #b3e

Imported from Completed

- [x] **M12 — config TUI (ratatui reducer; start/stop/config UI; Poke panel; TOML I/O; hot-apply via M10 IPC)** - config/reload readiness check complete (done 2026-06-28) #b3e
  - [x] Added an M12.1-style readiness pass before moving M12 to Done.
  - [x] Confirmed config schema is versioned, tolerant of unknown keys, and has stable defaults for all M0-M12 behavior.
  - [x] Confirmed all hot-applied fields map to engine options or command enums without leaking platform file paths, handles, or OS APIs into `honk-engine`.
  - [x] Confirmed reload is atomic: parse and validate outside the running engine, then apply a complete option set through the existing reload path.
  - [x] Confirmed platform capability display distinguishes user-enabled settings from backend unsupported or permission-denied states.
  - [x] Persisted future settings as planned/restart-required rather than implementing later milestones early.
