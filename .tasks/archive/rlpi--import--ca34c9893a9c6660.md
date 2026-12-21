# Task #rlpi

Imported from Completed

- [x] **Linux props and experimental Raspberry Pi support** - integrate and publish owned props, session reporting, and ARM64 labwc packages after the first refinement release (needs #rfnd, #rart, #rgui, #lpr) (ms #refine) (owner codex) #rlpi
  - [x] Qualify native ARM64 labwc placement, scaling and dependency/standalone behavior.
  - [x] Document experimental Pi 4/5 setup and the physical acceptance boundary.
  - [x] Integrate the first release and complete every platform/package/public-byte gate.
  - [x] Verify the deployed second-stage website release guidance.

TT;DR: Linux props and experimental Pi.

## Why
Deliver the user-approved refinement while preserving healthy installations and explicit platform claims.

## Scope
Owned Linux note/meme windows, honest placement capabilities and session detection, native ARM64/labwc proof, experimental Pi 4/5 documentation.

Authoritative sources: approved September 7 implementation plan, docs/adr/0041-refinement-native-settings-and-continuous-goose.md, current source/tests, docs/refinement-audit.md.

Preserve saved user settings/media, verified installer ownership, immutable releases, terminal protection, and graceful stop. Native hardware beyond this Windows PC is unavailable; hosted proof is identified separately.

## Plan
Implement the linked board subtasks; retain later release stages as separate tasks. At each failed check record the exact failure and fix or leave the gate open.

## Impact
Owned Linux note/meme windows, honest placement capabilities and session detection, native ARM64/labwc proof, experimental Pi 4/5 documentation.

## Acceptance
The requested behavior runs through its production path and the supporting evidence matches the claimed platform and installation.

## Verification
- [x] Relevant production-path regression tests pass.
- [x] Actual behavior or rendered output is inspected in its supported environment.
- [x] Integration and required package/release checks pass before publication.
- [x] Website release guidance is deployed and verified.

## Status
Complete. Published and publicly verified at `af0bec1394361902dca350d5d900d5c56f391046`. Complete candidate 34197518984, CI 34197525381, settings 34197525160, unchanged-main CI 34200176912/settings 34200202241, publication 34202588431 and all-eight fresh-public run 34205240737 pass. Every public asset and latest control was independently checked. Website PR #7/deployment 6323960197 is live with verified Linux/Pi guidance, 22 download mappings and manifest hashes. Physical Pi acceptance remains explicitly open.

## Activity
- 2026-09-08: Verified the completed website follow-through at source 5cc6f3a: production assets match the reviewed build, all 22 download mappings and manifest hashes match the public release, and Linux ARM64/Pi guidance is visible without advertising upcoming KDE permissions. Stage two is complete within its explicit physical-device boundary.
- 2026-09-08: Published v1.5.0 and passed every fresh-public lane. Independently downloaded all 47 assets and checked exact identity, 22 payloads, manifests and latest controls; handed the verified release to the website task. A documentation-branch updater test crossed the publication switch: CLI correctly selected 1.4.0, later TUI correctly selected 1.5.0, and its once-captured expected version rejected the difference. Preserve this fixture evidence and repeat against stable latest.
- 2026-09-08: Final candidate and unchanged-main qualification pass at af0bec1. Stage-one public-byte checks are complete, so the new v1.5.0 tag is building. This task retains its own fresh-public and website gates. Its release dependency is the completed first-stage implementation/publication evidence; #rr1's remaining website coordination does not block this build.
- 2026-09-08: Candidate 34195690566 proves the exact ARM64 musl archive launches its GTK prop companion and passes X11 compositor checks. Sway then exits with EPERM before its socket exists. Preserve the container's capability metadata and remove only its unnecessary realtime request, as already qualified for private KWin tests. The Windows host CI failure was a missing interactive test desktop; only that failed job was restarted.
- 2026-09-08: The native integration build catches an incorrect module path in the new prop descriptor launch. Use the companion module's actual exported function; the old candidate is superseded before package execution.
- 2026-09-08: Candidate 34191310461 exposed missing musl GTK dependencies in its Ubuntu fixture (native prop child exited 127). Move exact musl package execution to Alpine on the same native architecture; retain before/after archive identity and all capability checks. Integrate the shared verified-descriptor and invalid-receipt launcher fix for owned props.
- 2026-09-08: Banked all-eight production companion qualification, marked independent implementation complete and prepared the distinct second-stage candidate version/readiness record. Publication remains ordered after #rr1.
- 2026-09-07: Recorded successful native labwc 0.7.1 x64/ARM64 proof, inspected ARM64 captures and added Pi 4/5 64-bit Desktop installation/acceptance guidance with current Raspberry Pi primary documentation. Integrated the qualified first-stage source without publishing either stage early.
- 2026-09-07: Session inspection found a pure Wayland socket could silently select native mode despite the documented opt-in. Enforce the existing command/config choice before native initialization and add a real labwc refusal/readback probe.
- 2026-09-07: Added an optional finite SESSION response without changing existing STATUS bytes. CLI, TUI and the Rust GUI service show live runtime details; untrusted desktop names are reduced to known labels and cannot enable capabilities. Native readback and packaging remain pending.
- 2026-09-07 — created from the user-approved implementation plan (agent: codex).
