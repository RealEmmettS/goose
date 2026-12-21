# Task #f1c

Imported from Completed

- [x] **M10 — single-instance + IPC command channel (start/stop/do/reload), no tray, no global quit key** - local CLI/TUI-only control plane plus terminal-window protection readiness (done 2026-06-27) #f1c
  - [x] Added an M10.1-style readiness pass before moving M10 to Done.
  - [x] Confirmed IPC transport is local-only, same-user scoped, and not exposed on the network.
  - [x] Confirmed command payloads use structured enums rather than free-form strings after CLI normalization.
  - [x] Confirmed Windows named-pipe, macOS Unix-socket, and Linux Unix-socket readiness share the same engine-facing command model.
  - [x] Removed non-IPC stop semantics from the roadmap: no system tray, no global quit key, CLI/TUI control only.
  - [x] Added terminal-window protected filtering and regression coverage readiness for foreign-window ride, collect-window, and future spicy behavior paths.
  - [x] Added ADR 0004 and updated README, AGENTS, CLAUDE, canonical plan, task details, and both changelogs.
