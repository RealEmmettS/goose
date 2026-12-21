# Task #c8a

Imported from Completed

- [x] **M8 — foreign-window drag + perch & ride** - ride a dragged window; includes engine/platform readiness check for window capabilities (done 2026-06-26) #c8a
  - [x] Add an M8.1-style readiness pass before moving M8 to Done.
  - [x] Confirm the engine uses neutral concepts such as `ForeignWindowId`, capability tokens, or intent commands, not raw platform handles.
  - [x] Confirm window movement/watch support is capability-gated across Windows, macOS, X11, and native Wayland no-op/degraded mode.
  - [x] Confirm negative monitor coordinates, mixed DPI, and future per-monitor overlays are not ruled out by the engine API.
  - [x] Add follow-up tasks for any platform or performance gaps discovered during the M8 readiness pass.
