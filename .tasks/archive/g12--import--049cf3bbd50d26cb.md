# Task #g12

Imported from Completed

- [x] **Polish settings navigation and shared app icons** - selected tabs, controlled scrolling, seasonal and petting refinements, consistent artwork and the fully qualified update (needs #g15, #g16) (owner codex) (done 2026-10-20) #g12
  - [x] Reproduce installed behavior and record the user's Windows logo and settings acceptance.
  - [x] Make selected tabs distinct and scrolling smooth, bounded and respectful of reduced motion.
  - [x] Show the Wayland switch only on supported Linux builds while preserving saved values.
  - [x] Put seasonal and leaf switches on Appearance, default seasonal effects off, and verify live clearing.
  - [x] Require intentional rubbing before the first petting reaction and verify the visible timing.
  - [x] Investigate the reported intermittent black rectangles and retain the exact acceptance limits.
  - [x] Use consistent application artwork in Windows/Linux tray icons and verify the Mac menu-bar treatment.
  - [x] Validate native behavior, all required source/candidate/main gates and the complete immutable update.
  - [x] Verify the installed public Windows runtime and settings while preserving saved preferences and stopped state.
    > Final installed acceptance: `target/v1.11.3-installed/installed-verification-20261020T085247887Z-c732bec13bab400b8d52ebce592b81f9/installed-verification.json`; earlier failures remain in the task history.
  - [x] Verify fresh public downloads and coordinate the website release guidance.

TT;DR: Improve settings navigation and scrolling, hide unsupported Wayland controls, and align tray/menu artwork with the application logo. Ship the changes together as the next immutable update.

## Why
The user verified that the latest Windows app now has its logo and opens settings successfully. They report indistinguishable selected tabs, a wheel step that runs to the bottom, and a Wayland switch on Windows. They also request consistent tray/menu and application artwork.

## Scope
Keep the existing settings layout, shared Rust configuration service, saved preferences, runtime behavior, installer ownership and approved application artwork. Change navigation styling, scroll behavior, platform visibility and control-surface icon presentation. Preserve the Mac template adaptation where required for native menu-bar appearance.

## Plan
Reproduce the installed behavior, correct the existing presentation/configuration seams, and qualify real native interaction before the complete release gates. The original release plan targeted v1.11.1; subsequent correction and acceptance records are retained below.

## Acceptance
The selected page remains visually distinct after hover/focus moves. A wheel step makes a small smooth movement and stops; repeated/reversed input, boundaries and reduced motion remain predictable. Unsupported platforms do not show the Wayland switch. Application and system-control artwork are consistent and readable at native sizes. Publish only after the same-source release and public-distribution gates pass.

## Evidence

- User confirms the installed Windows logo and settings launch work; the installed command and running immutable slot report 1.11.0.
- Native Windows settings window opens from the current installed path and displays the Goose icon and version.
- The selected ghost button loses its distinguishing fill away from hover. The SDK gives one 40-unit Windows wheel step a velocity of 2400 units/second with a 0.86 per-second decay.
- The rebuilt v1.11.1 window passes all five selected-tab appearances, single-notch settling, reversal and Windows Wayland absence. The isolated file retains its original hash. SDK tests/check/build, Rust fmt/clippy/workspace tests/release build and 141 Python checks pass locally (three host-specific skips).
- The existing lifecycle-only Windows test passes with an actual registered/recovered tray. The installed v1.11.0 runtime is restored and its current saved configuration hash is unchanged. Logs and native state evidence are under `target/settings-polish-review/`.

### Final delivery

| Criterion | Oracle / invocation | Raw result or pointer | Interpretation | Limitation | Status |
| --- | --- | --- | --- | --- | --- |
| Immutable release and independent public bytes | Same-source release workflow, fresh-public workflow and `target/verify_public_release.py` | [v1.11.3 readiness](../../docs/readiness/v1.11.3-readiness.md), publication 39390031007, `target/v1.11.3-public/verification.json` | Attempt 2 passes all 53 effective required jobs and publishes 47 immutable assets; All eight exact-tag public-install lanes pass on their first attempt; 47 assets, 22 payloads and 295,585,339 bytes pass GitHub size/digest, sidecar, checksum, rebuilt-manifest and all five latest-control comparisons | Preserve failed candidate UI Automation attempt and unchanged passing retry; cause unknown | PASS |
| Actual installed settings and runtime | Official updater, DTF selected-key comparison, four-route verifier, isolated scroll/lifecycle checks, independent state captures | `target/v1.11.3-installed/update-20261020T085102Z-96eabe68614845bf8951d238bfe7a867/update-result.json`; `target/v1.11.3-installed/public-msi-companions-20261020T085206424Z-dbd6e6fcb5754aedbd4e2c2a75f7d485/evidence.json`; `target/v1.11.3-installed/installed-verification-20261020T085247887Z-c732bec13bab400b8d52ebce592b81f9/installed-verification.json`; `target/v1.11.3-installed/scroll-public-20261020T085418140Z-3c05a7c67ec74f428ebea1dbaca73ce2/native-evidence/quantitative-assessment.json`; `target/v1.11.3-installed/lifecycle-public-20261020T085547585Z-cf10203b7df5471aa0ee354f4ca367b8/wrapper-result.json`; `target/v1.11.3-installed/final-20261020T085823617Z-7d18e19093f348ad9f31909111de80ce.json` | The approved official v1.11.3 update, all six public-MSI payload comparisons, all four real installed settings routes, fifty native scroll traces and runtime lifecycle checks pass. Independent final readback preserves the exact original configuration, startup off in the receipt and both Run hives, and the stopped state. | Native automation does not prove physical wheel, screen-reader or sign-in acceptance; g13 deferred and g14 unresolved | PASS |
| Website and documentation validation | Exact deployment/readback and local documentation checks | `target/v1.11.3-website-readback.json`; `target/v1.11.3-qualification/final-docs-validation.json`; `target/v1.11.3-qualification/final-docs-python-tests.log` | Exact READY production, main CI and all five final live checks pass; local documentation checks pass with 168 tests, three expected skips, 35 valid local links, whitespace and the available full basic secret scan | Preserve approved r6 artwork, fonts and agreement. Final documentation commit/PR/main delivery remains separately tracked in `target/v1.11.3-final-git.json` | PASS for website and local validation |

## Verification
- [x] Native selected-tab, scroll and platform-control behavior passes with an isolated profile.
- [x] Scroll checks cover bounded settling, repeated/reversed input, boundaries and reduced motion.
- [x] Each platform's tray or menu icon matches its existing application artwork; Mac template identity and native decoding remain correct.
- [x] Required local checks and exact-source CI, candidate and unchanged-main gates pass.
- [x] Installed public Windows identity, native settings, runtime lifecycle and saved state are verified.
- [x] Complete immutable release and all fresh-public lanes pass; public bytes and website guidance are verified.

## Status
Complete — Settings navigation, bounded scrolling, seasonal/petting changes and shared artwork are delivered through the immutable update sequence. The subsequent immutable v1.11.3 patch completes the previously failed direct settings-entry acceptance while preserving the startup-off installer correction. The approved official v1.11.3 update, all six public-MSI payload comparisons, all four real installed settings routes, fifty native scroll traces and runtime lifecycle checks pass. Independent final readback preserves the exact original configuration, startup off in the receipt and both Run hives, and the stopped state. PASS: exact READY production, main CI and all five final live checks. Extended comparisons/endurance remain deferred under #g13, and #g14 remains unresolved. Preserve the release history below.

## Qualification history before v1.11.3 acceptance

Active installed acceptance. Final source 91a31cedcdf621f6b067557b1ebf1750514c6454 passes 33 standalone, 45 candidate, 37 main, 45 publication and all eight fresh-public checks. The immutable v1.11.1 release contains all 47 audited assets; website guidance is live from 9f38a07c6dda9ef4fe08b2900e7deba7fab150a2. After the operator approved a fresh Windows prompt, the official Global MSI update succeeded. Public settings identity, four GUI routes and isolated scrolling passed, but configuration preservation exposed startup being re-enabled; #g15 owns the reproduced installer correction. The exact configuration was restored through the settings service and startup is off. Installed acceptance remains open for the corrected update. Preserve the initial canceled attempt and later failure. The operator explicitly deferred #g13's extended performance comparison/endurance runs; #g14 remains unresolved without implying a renderer fix.

The corrective v1.11.2 release is now public from d5b898e9f0bc0e751dffe6b6068a35026b2b082f,
with 53 passing publication jobs, all eight fresh-public lanes, 47 audited assets and passing
live website checks. After an initial canceled administrator prompt, the operator approved
the official update. Exact installed files, unchanged configuration, startup off, native
scrolling and runtime lifecycle pass. Two direct settings routes fail their input-idle gate
while their windows respond; #g16 owns the bounded readiness correction. The installed-public
gate remains open for complete entry-route acceptance.

## Activity
- 2026-10-20 04:03 — Complete #g16, then #g15 and #g12 after exact-source publication, all eight fresh-public lanes, independent asset verification, approved installed acceptance and live website delivery; record final Git identity separately. Preserve all earlier failed/canceled observations and unchanged retries; #g13 remains deferred and #g14 unresolved. (agent: codex)
- 2026-10-20 — Complete the approved v1.11.2 update with exact payload and saved-state proof, public native scrolling and runtime lifecycle. Retain failed direct settings-controller readiness and track the new patch under #g16. (agent: codex)
- 2026-10-19 — Publish the startup-preservation patch v1.11.2 after complete source, candidate, main and publication qualification; all fresh-public lanes, independent assets and live website checks pass. The official local update reaches canceled administrator approval and preserves v1.11.1 with its exact original configuration and startup off. Keep installed acceptance open for normal approved installation. (agent: codex)
- 2026-10-19 — Complete the approved installed update and public native scrolling; discover unintended login-startup opt-in during configuration preservation. Restore the exact disabled preference and track the reproduced fix under #g15. (agent: codex)
- 2026-10-19 — Publish v1.11.1 after all 45 release jobs pass; verify all 47 public assets and all eight fresh-public lanes. Merge and verify the exact website handoff while preserving r6 artwork, fonts and agreement. The official local update stops safely at canceled Windows administrator approval; retain unchanged installed-state evidence and leave installed-public acceptance open. (agent: codex)
- 2026-10-19 — Pass final native scrolling and all exact-source candidate/main gates, merge PR 23 without changing the qualified commit, and create the v1.11.1 tag. Retain the Apple ticket-service failure, unexplained first Intel Mac stop result and Windows updater-output sampling failure alongside their unchanged successful reruns. Start publication run 39231263056. (agent: codex)
- 2026-10-19 — Operator directed publication of the completed changes while extended performance testing remains deferred. Proceed with the final native scroll/build check and complete same-source release gates. (agent: codex)
- 2026-10-19 — Operator approved implementation and release with four performance passes, fixed budgets and a separate bounded transparency investigation. Resume final qualification after #g13; preserve the pending edits and existing release gates. (agent: codex)
- 2026-09-09 — Move the seasonal and autumn switches to Appearance, default the master off while retaining saved choices, and gate all petting reactions behind sustained rubbing. Configuration, live leaf clearing and timed input tests pass. Run a five-minute installed-binary overlay test with a separate profile: the user sees no black rectangles; seven native presented-pixel records have valid alpha and no opaque black pixels. Preserve the original report and do not claim a renderer fix. Leave the user's stopped runtime and saved preferences intact.
- 2026-09-09 — Correct selected-tab styling, bound scroll momentum and filter Wayland by platform. Inspect all five rebuilt native pages and a single wheel step plus its settled/reversed state with an isolated profile. Retain the hidden Wayland value. Load Windows tray artwork from its actual application resource; use the existing Linux/Mac application PNG for their control surfaces. Preserve the user's approved application art.
- 2026-09-09 — User adds tray/menu icon consistency to the settings fixes and authorizes one new release. Inspect the installed 1.11.0 window, SDK scroll physics and shared control-surface icon paths.
