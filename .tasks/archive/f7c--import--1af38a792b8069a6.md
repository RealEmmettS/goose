# Task #f7c

Imported from Completed

- [x] **M16–M18 — macOS / Linux X11 / Wayland backends** - in-tree macOS backend plus Linux control-runtime foundation, status/TUI capability reporting, scripts/readiness handoff, ADRs, docs/changelogs, and full Windows-host gate/cross-target checks complete; host GUI smoke split to #m16r/#m17r/#m18r (done 2026-07-01) #f7c
  - [x] Land M16 macOS backend/runtime/status/.app-staging implementation in-tree.
  - [x] Split M16.1 macOS-host readiness smoke to follow-up #m16r with repeatable `script/smoke_m16_macos.sh`.
  - [x] Land M17/M18 Linux control-runtime foundation: Linux `start`, Unix IPC status/reload/stop/poke, X11-first/`--wayland` detection, terminal classifier, local-time sampling, command-player audio, and honest unsupported/failed capability reporting.
  - [x] Split M17.1 Linux X11 visible backend readiness to follow-up #m17r with host-smoke requirements.
  - [x] Split M18.1 native Wayland reduced-mode readiness to follow-up #m18r with repeatable `script/smoke_m17_m18_linux.sh`.
  - [x] Added readiness pass record in `docs/readiness/m16-m18-readiness.md`.
  - [x] Confirmed `honk-engine` stays OS-free and architecture-neutral after each backend is added.
  - [x] Confirmed backend support is reported through capabilities, not compile-time assumptions inside engine tasks.
  - [x] Confirmed each implemented backend has terminal-window detection/filtering before emitting foreign-window, collect-window, or spicy-behavior targets.
  - [x] Confirmed degraded paths are explicit and user-visible for macOS permission denial, X11 unavailability, and native Wayland unsupported mischief.
  - [x] Confirmed install/package target implications are captured for Intel/Apple Silicon, x64/ARM GNU, and x64/ARM musl where applicable.
