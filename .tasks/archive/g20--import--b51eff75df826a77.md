# Task #g20

Imported from Completed

- [x] **Simplify desktop controls, profiles and preview** (owner codex) #g20
  - [x] Add Home, profile switching and rendered draft previews
  - [x] Start on app open and preserve graceful quit
  - [x] Verify searchable Mac sidebar and backed-up CLI and General reset
  - [x] Package and verify the redesigned Goose launcher icon
  - [x] Verify accessible native controls across platforms

TT;DR: Simplify desktop controls, profiles and preview.

## Why
Operator approved the Apple Silicon and cross-platform overhaul with pre-tag review.

## Scope
Simplify desktop controls, profiles and preview. Keep existing installations and the published catalog compatible.

## Acceptance
Complete every check below with recorded evidence.

## Verification
- [x] Add Home, profile switching and rendered draft previews
- [x] Start on app open and preserve graceful quit
- [x] Verify searchable Mac sidebar and backed-up CLI and General reset
- [x] Package and verify the redesigned Goose launcher icon
- [x] Verify accessible native controls across platforms

## Status
Complete for native control verification. Physical screen-reader acceptance remains open.

## Activity
- 2026-12-11 — Opened for the approved implementation. (agent: codex)
- 2026-12-12 — Built the native window, exercised the saved profile and draft workflow, then added Mac sidebar navigation, system accent, grouped settings and AppKit commands. Native lifecycle and revision checks continue. (agent: codex)
- 2026-12-12 — Matched the requested System Settings sidebar and verified actual search, changing switches, color drafts, cancellation and reset backups. Ten isolated app cycles passed. Reworked the Windows fixture so installation leases finish before app activation. (agent: codex)
- 2026-12-12 — Windows and Linux fixtures tried to click a saved profile below the visible pane. Scroll to the whole row before clicking, retain switch and saved-file assertions, then rerun the native matrix. (agent: codex)
- 2026-12-12 — Profile selection succeeded after scrolling. Linux deletion readback raced the identical status from rename. The captured final window still showed Working. Require removal of the row alongside completed status, and wait for modal dismissal and pending edits. (agent: codex)
- 2026-12-12 — Windows UI Automation exposed a spurious restart instruction for an already stopped runtime after a multi-monitor edit. Corrected save and reset feedback using the actual reload outcome and kept the exact native status assertion. (agent: codex)
- 2026-12-12 — The supplied Dock screenshot showed the small silhouette on an automatic gray tile. Export the requested close-up portrait for the three desktop launchers. Retain the alpha silhouette for the Mac status item and Linux tray. (agent: codex)
- 2026-12-12 — Generated the large portrait, verified ten ICNS representations, the 512 px export, seven ICO sizes and the unchanged status template. The updated SDK scene suite passed. A locked desktop exposed a repeating AppKit menu link. Count distinct elements under the existing bound, retain the failed probe, and rerun with an unlocked window. (agent: codex)
- 2026-12-12 — All twelve native Mac accessibility checks passed on the unlocked desktop. Replaced the glossy launcher portrait after review with an editable vector drawing of Goose stealing the pointer. Check the sealed bundle and derived sizes again. (agent: codex)
- 2026-12-12 — Verified the vector artwork in NSWorkspace. At 16 and 32 pixels Finder added a second gray frame. Separate test bundles isolated the issue to the tiny bitmaps. Starting at 64 pixels fixed all seven checked sizes. The current universal app also passed accessibility checks and isolated resets during active and deferred changes. (agent: codex)
- 2026-12-12 — After an unsuccessful locked-desktop probe, all twelve AX checks passed on the final ebdce7e universal Mac development bundle with the desktop unlocked. (agent: codex)
- 2026-12-12 — Native settings run 48948070124 passed on all eight targets at ebdce7e. The local final Mac accessibility rerun passed. These are API and integration checks, separate from physical screen-reader acceptance. (agent: codex)
