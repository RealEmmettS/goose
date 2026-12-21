# Task #b7f

Imported from Completed

- [x] **M7 — cursor mischief (warp + nab sub-states)** - clicking the goose now starts NAB when cursor warp is supported; the goose bites the cursor, runs a bounded HYPR-style burst while holding it, and releases safely; M7.0/M7.1/M7.2 review work and visual acceptance completed (done 2026-06-26) #b7f
  - [x] Inspect the current task and world APIs, especially how `HyperTask` interrupts and restores work from M6.
  - [x] Add a platform-free cursor-mischief task/state model in `honk-engine`.
  - [x] Add the Windows cursor-warp capability while keeping unsupported-platform denial explicit.
  - [x] Wire cursor nabbing into click/roam behavior only when mouse stealing is enabled and cursor warp is supported.
  - [x] Add focused engine/world regression coverage for cursor nab transitions, disabled/unsupported paths, retargeting, timeout/drop, command drain, and M6 suppression during nab.
  - [x] Run the full local gate and a non-invasive startup smoke.
  - [x] Update `CHANGELOG.md` and `HUMAN_CHANGELOG.md` together for M7.
  - [x] M7.0 completed-milestone audit — re-checked M0-M6 against `honk300_plan.md`, fixed stale repo/module status docs, and added follow-up `#p4d` for fullscreen overlay present-cost measurement/optimization.
  - [x] M7.1 honk-engine cross-platform readiness pass — confirmed `honk-engine` remains platform-free and checked Windows, Linux, and macOS target coverage through rustup.
  - [x] M7.2 renderer/runtime architecture spike — compared sprite atlas, `tiny-skia`/`resvg`, Vello/wgpu, Skia, Macroquad/ggez/Bevy; selected a custom CPU sprite/atlas blitter as the future efficient/customizable cross-platform renderer while keeping platform backends on plain premultiplied pixels.
  - [x] Visually confirm default cursor-drag behavior and goose visual polish in the running app before moving M7 to Done.
  - [x] Split the accepted Renderer V2 sprite-atlas implementation into follow-up backlog task `#r2v`, including atlas metadata, anchor/hit-mask format, premultiplied blit path, and platform-present integration.
