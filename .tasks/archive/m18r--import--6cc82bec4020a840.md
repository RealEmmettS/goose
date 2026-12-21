# Task #m18r

Imported from Completed

- [x] **M18.1 — native Wayland reduced-mode readiness** - CI-smoked visible layer-shell reduced mode with IPC stop/poke/reload/status and explicit unsupported mischief evidence on Linux x64/ARM (done 2026-07-02) #m18r

TT;DR: Implement and validate native Wayland reduced mode: visible layer-shell overlay, local IPC control, and explicit unsupported mischief behavior.

## Status

Done - Linux x64 and ARM CI smoke passed and the run URL/evidence is recorded.

## Why

Native Wayland deliberately blocks global cursor warp, synthetic input, and portable foreign-window move/enumeration. M18 should still render and remain controllable while reporting those tricks as unsupported.

## Acceptance

- `--wayland` starts a visible reduced-mode overlay on at least one supported Wayland compositor path.
- `honk300 status`, reload, stop, and direct honk/mud/wander pokes work through Unix IPC.
- Cursor nab, foreign-window ride, collect-window move/type, and keystroke synthesis report unsupported instead of crashing or hanging.
- Terminal protection assumptions are documented for any compositor-specific metadata used later.
- `script/smoke_m17_m18_linux.sh` passes for default and forced-Wayland degraded control behavior.
- Linux-host CI smoke records compositor/session details and visible-pixel proof.

## Activity

- 2026-07-02 - moved to Done after GitHub Actions run
  <https://github.com/RealEmmettS/goose/actions/runs/28569332035> passed native Wayland
  reduced-mode smoke on `ubuntu-latest` and `ubuntu-24.04-arm`, including headless sway visible
  frame proof, IPC status/reload/stop/poke, explicit unsupported mischief status, workspace tests,
  and Linux GNU/musl target checks.
- 2026-07-01 - added native Wayland reduced layer-shell rendering, isolated headless-sway smoke, visible-frame proof, and unsupported-mischief checks; kept this card open pending CI evidence.
- 2026-07-01 - split from completed M16-M18 implementation card after native Wayland control/degradation semantics landed but visible layer-shell rendering remained host-specific follow-up work.
