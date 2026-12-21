# Task #a6e

Imported from Completed

- [x] **Native Wayland full-support research + integration path** - current upstream review found no portable full-parity client path; ADR 0021 defines a reduced portable base plus explicit portal/KDE/GNOME/wlroots capability adapters, with implementation split into follow-up cards (done 2026-07-12) #a6e
  - [x] Reconcile current plan and architecture assumptions.
  - [x] Research overlay, pointer, input, toplevel, move, portal, and compositor-extension paths.
  - [x] Publish the portable/wlroots/KDE/GNOME/portal/XWayland/privileged capability matrix.
  - [x] Define honest native support as capability strata rather than universal parity.
  - [x] Record ADR 0021 and the concrete adapter/testing/release path.
  - [x] Split portable/portal, KDE, and GNOME/wlroots implementations into follow-up cards.

TT;DR: Full native Wayland parity is not portable; retain reduced mode and add explicit portal or compositor adapters as separate future capabilities.

## Status

Done on 2026-07-12. ADR 0021 and the linked research report record the conclusion and integration
path. No v1.0.0 runtime behavior was expanded.

## Evidence

- Reviewed current core Wayland, wayland-protocols staging/unstable, wlroots, XDG Remote Desktop
  and libei, KDE KWin, GNOME Mutter, and XWayland sources.
- Built a matrix for portable, wlroots, KDE, GNOME, portal, XWayland, and privileged-helper paths.
- Separated overlay, pointer, input synthesis, toplevel identity, geometry, and move capabilities.
- Recorded a layered adapter architecture and split implementation into visible follow-up cards.

## Activity

- 2026-07-12 20:16 - Completed the upstream capability audit, accepted ADR 0021, documented the
  matrix and release boundary, and queued distinct portable/portal, KDE, and GNOME/wlroots follow-up
  implementations (agent: codex).
