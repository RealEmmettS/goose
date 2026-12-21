# Task #g21

Imported from Completed

- [x] **Qualify and publish Goose 1.12.0** (needs #g18, #g19, #g20) (owner codex) #g21
  - [x] Verify exact source and signed candidate across eight targets
  - [x] Review motion clips, settings and all measurements with operator before tagging
  - [x] Verify unchanged main, publish atomically and check public assets
  - [x] Update the managed Mac install and verify production website
  - [x] Correct empty Windows tray log handling and record fresh installer checks

TT;DR: Qualify and publish Goose 1.12.0.

## Why
Operator approved the Apple Silicon and cross-platform overhaul with pre-tag review.

## Scope
Qualify and publish Goose 1.12.0. Keep existing installations and the published catalog compatible.

## Acceptance
Complete every check below with recorded evidence.

## Verification
- [x] Verify exact source and signed candidate across eight targets
- [x] Review motion clips, settings and all measurements with operator before tagging
- [x] Verify unchanged main, publish atomically and check public assets
- [x] Update the managed Mac install and verify production website
- [x] Correct empty Windows tray log handling and record fresh installer checks

## Status
Complete. Published v1.12.0 and verified the production website and managed Mac update. See docs/readiness/v1.12.0-readiness.md for the original and supplemental checks and remaining limitations.

## Activity
- 2026-12-11 — Opened for the approved implementation. (agent: codex)
- 2026-12-12 — No tag or public changes. Native comparison and review evidence pending. (agent: codex)
- 2026-12-12 — Draft PR 30 and untagged candidate run 151 exposed native settings, permission, Linux identity, audit and Windows installer failures. Keep this evidence separate from subsequent runs. (agent: codex)
- 2026-12-12 — Approved the green icon and deployment after review of the gallery and resource overruns. Started candidate 154 for ebdce7e and stopped superseded, unpublished pre-icon 153. The website preview served the new interaction, validated the current manifest and passed all 44 URL checks. (agent: codex)
- 2026-12-12 — The website deployed from 74efb2c after all four preview checks. Production JavaScript and CSS matched locally, with all 44 download URLs and sizes verified on stable 1.11.5. (agent: codex)
- 2026-12-12 — All 33 applicable source checks for ebdce7e and all four website main checks passed. Gatekeeper and stapling accepted the signed candidate app and DMG locally. Verified both architectures and all twelve native AX checks. The candidate workflow is completing remaining package checks. (agent: codex)
- 2026-12-12 — All 56 candidate jobs passed. The 47 files validated against the complete artifact archive and the Mac producer. Merged PR 30 at ebdce7e with no source change and started Native settings on main alongside CI. (agent: codex)
- 2026-12-12 — All 45 applicable main checks and all 56 production jobs passed on ebdce7e. Published all 47 files at v1.12.0. Verified both routes, rebuilt the manifest, checked signatures and all 44 website URLs. The managed Mac update preserved settings, login and runtime state and matched all 14 files. (agent: codex)
- 2026-12-12 — First public x64 run 48958908850 failed in the tray smoke script. The archived runtime error log was empty. Verify the diagnostic path and rerun the immutable release checks. (agent: codex)
- 2026-12-12 — In run 48958908850 all twelve other jobs passed. The unchanged x64 retry stopped at the same empty-log read. Reproduced the exception with the archived empty file in PowerShell. Preserved the independent checks for both waived and ordinary hosts. The local script suite ran 175 tests with two skips. Started the supplemental 13-job public download run 48959964531 on da152d7. The tag and release files are unchanged. (agent: codex)
- 2026-12-12 — All 13 supplemental installer jobs passed after retrying Intel Mac checkout following a network failure. Both Windows runs passed with the new empty-log handling and existing tray host exceptions. x64 registration was unobservable and ARM64 reported unavailable. Retained the original failed workflow and all performance overruns. (agent: codex)
