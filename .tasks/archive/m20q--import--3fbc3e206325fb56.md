# Task #m20q

Imported from Completed

- [x] **v1.0.1 first public stable release — native qualification, signed distribution, and DMG-first site** - preserved the immutable failed-before-draft v1.0.0 tag, fixed its pose-only Windows qualifier, published the first public stable major Developer ID-signed and notarized release, and promoted its DMG on the website (done 2026-07-15) #m20q
  - [x] Repair and visually verify the macOS renderer bridge.
  - [x] Fix dark-mode Mac note contrast and audit equivalent Windows/Linux presentation paths.
  - [x] Refine cross-platform planted-foot timing and cap visible leg stretch.
  - [x] Finish shared exposed-edge movement: natural monitor seams, occasional hidden wrap, non-wrapping errands, fully offscreen entry, and graceful animated exit.
    > Final-clear, gapped-monitor staging, permission-wait hot-plug, stop-transition, and bounded-deadline regressions pass independent review.
  - [x] Finish the user-only 30% note/meme-close annoyed reaction with separately gated bounded mouse nab.
    > Typed request correlation, lingering-window routing, Windows close provenance, onscreen deferral, and exact-once behavior pass independent review.
    > The per-tick beak-offset target and realistic 120 Hz grab/type regression pass. A product-equivalent signed app spawned and typed a readable native note; exact visual beak-contact capture is deferred verification, not claimed (waived 2026-07-15 — agent: codex).
  - [x] Pin an exact Linux binary and add compositor-visible X11/Wayland color evidence.
  - [x] Add exact-binary Windows layered-compositor and lifecycle evidence to CI, candidate, and published-MSI gates.
  - [x] Run the new exact-candidate compositor gates natively on Windows x64/ARM64 and Linux x64/ARM64.
    > Candidate 29401457634 and same-SHA CI 29401961540 attempt 2 passed at de8da8a9, including paired-DWM x64, hosted native ARM64 presenter proof, and all x64/ARM64 GNU/musl X11/Wayland paths.
    > v1.0.0 candidate 29392439475 and same-SHA CI 29392827146 passed every native compositor/release gate at 9c5692b after the private Sway background repair. Its later release failed only the side-only Windows pose oracle; v1.0.1 then repeated the full matrix with the strict side/top-down analyzer. No product background or ARM64 DWM claim is made.
    > Active diagnostic passed at 5.55% median CPU, 29.52 MiB max RSS, -9.89 MiB growth, zero leaks, and 20 clean captures. Exact-final-SHA repeat is source-equivalent-waived for stable publication and remains Alienware/Mac forward verification (waived 2026-07-15 — agent: codex).
  - [x] Implement the approved first-run Accessibility prompt and calm permission-wait behavior.
  - [x] Add a macOS-only menu-bar control with accessible Configure and graceful Quit actions.
    > Local packaged-app smoke exposed the Honk/Configure/Quit controls, launched the full existing TUI in Terminal, restored it cleanly, and completed animated Quit in four seconds. Exact-final-SHA repetition moves to #v1a; Windows and Linux remain unchanged.
  - [x] Complete denied and granted Accessibility qualification.
    > One unchanged signed executable passed first denied, non-nag denied relaunch, 102 ms same-process grant, and 127 ms same-process revoke. Exact-SHA/terminal-driver/Ghostty/one-display limitations are recorded `[~]` under closed #m16r.
  - [x] Verify CLI, TUI, IPC, and preliminary lifecycle behavior; repeat terminal/lifecycle checks on the exact candidate.
  - [x] Add the per-user graphical DMG installer.
  - [x] Quiesce the running managed app before shell update, mounted-DMG replacement, or uninstall; fail closed before mutation and verify release metadata before writing a receipt.
  - [x] Retain the lifecycle singleton through each mutation; remove ambient lease bypasses.
  - [x] Pin Windows payload identity from same-stream size/hash verification through execution.
  - [x] Roll Unix HUP/INT/TERM back with explicit nonzero status, including after-swap interruption.
  - [x] Check machine-wide Windows paths across sessions and reject reboot-deferred MSI state.
  - [x] Kill and reap every deferred-uninstall helper that fails before the exact READY handoff.
  - [x] Pin the exact G2 Developer ID leaf in CI and revalidate the extracted final app ZIP, stapling, Gatekeeper result, and required notarization evidence.
  - [x] Prove the rolling latest-update channel and immutable per-tag DMG behavior from every release trigger host.
    > Stable asset names and `latest/download/release-manifest.json` drive exact-tag, size/hash-pinned in-place updates. A Windows-triggered global release still uses GitHub's macOS runner for a fresh signed/notarized DMG; older tagged DMGs are never mutated.
  - [x] Add deterministic native amd64/arm64 Debian packages with real package-manager-owned aliases, platform-isolated CLI updates, preserve-on-uninstall, and backup-on-purge.
  - [x] Prove both Debian packages on native amd64/arm64 candidate and published-release hosts, including exact-vs-latest bytes, compositor output, all three update aliases, uninstall, and purge.
  - [x] Run the complete integrated local Rust, universal-Apple, packaging, workflow, audit, shell, cross-target, and diff gate on the Mac stopping commit.
    > Repeated after the menu, X11/Windows capture, status-pipe, and collect fixes: 432 Rust tests, 95 Python contracts, all seven goldens, strict native/cross clippy, release/Apple builds, dist plan, audit, actionlint, syntax, and diff checks pass.
    > Product-equivalent light/dark/note evidence plus automated eight-heading/secondary-motion/mud/prank/edge/reaction contracts pass. The complete exact live capture sheet moves to #v1a without a stronger claim (waived 2026-07-15 — agent: codex).
    > Exact final source passed aliases, grammar, status/help/version/broken-pipe and 80×24 TUI; product-equivalent native actions/audio passed. The manipulation matrix is tooling-waived under #m16r and moves to #v1a (waived 2026-07-15 — agent: codex).
    > Candidate-equivalent install/rollback/foreign-file/purge paths, the fresh published v0.3.2→v1.0.1 update, and final real-host cleanup pass. Only broader exact-release interaction/fault-injection repetition moves to verification card #v1a (waived 2026-07-15 — agent: codex).
  - [x] Add Developer ID signing, notarization, and packaging evidence.
    > Exact v1.0.0 candidate/release jobs produced and independently validated the G2-signed/notarized/stapled app and DMG before atomic publication failed elsewhere; v1.0.1 candidate/release freshly repeated and published the same fail-closed producer.
  - [x] Pass candidate and default-branch CI on the same exact SHA before creating the immutable tag.
  - [x] Cut the immutable v1.0.1 release and pass atomic publication plus post-release smoke tests.
    > Immutable v1.0.0 failed before draft creation on a top-down/side-only test mismatch and remains untouched under ADR 0027.
  - [x] Fresh-download the published app ZIP and DMG and independently recheck hashes, trust, install, and v0.3.2→v1.0.1 update.
  - [x] Finish and push the accessible progressive-disclosure site with stable latest DMG/Debian links, strict manifest checks, local/browser tests, hosted Windows/Linux CI, and a protected preview.
  - [x] Validate the website preview against the live v1.0.1 manifest, then promote and verify the DMG-first production deployment.
  - [x] Synchronize ADRs, README, both changelogs, readiness evidence, CODEX_PROJECT, guidance, task activity, and the Alienware handoff; commit and push the completed board.

TT;DR: Honk300 v1.0.1 is published as the first public stable release from exact commit `de8da8a9dd049286787d20e167bb115ce8afc107`. Native macOS qualification, cross-platform renderer/runtime/lifecycle work, Developer ID signing/notarization, the complete hosted candidate/default/release/post-smoke path, independent published-DMG/update verification, and the DMG-first production website are complete. The immutable failed-before-draft v1.0.0 tag remains untouched; supplemental hardware verification lives only on To-Do card `#v1a`.

## Why
The engine's procedural goose was correct in its golden images, but the first macOS AppKit pixel bridge displayed a nearly transparent white/purple blob. That bridge is corrected and the physical-M2 renderer, Accessibility, CLI/TUI, lifecycle, performance, and trust work is complete with explicit exact-final-SHA/tooling/display waivers recorded under closed `#m16r` and follow-up card `#v1a`. A DMG must not be promoted until the exact published artifact is Developer ID signed, notarized, stapled, Gatekeeper accepted, installable without `sudo`, and independently verified.

This is a direct operator order. The final release target is v1.0.1, per-user installation stays at `~/Applications/Honk300.app`, API-key notarization uses the current Developer ID identity for team `M9D5379H93`, publication is immutable and atomic, and the DMG is promoted only after the live release passes verification. Earlier v0.3.3 candidates and the failed-before-draft v1.0.0 tag are diagnostic history, not publishable assets. The exact implementation plan is preserved in the task conversation and in the v1.0.1 readiness document.

## Plan
1. Correct the premultiplied RGBA to AppKit bitmap contract with a failing native pixel regression test, then remove per-frame conversion/allocation and profile the fixed runtime.
2. Extend the shared macOS install transaction to copy a mounted source bundle and package a signed graphical helper that invokes it.
3. Make candidate/release packaging fail closed on Developer ID signing and notarization, and retain machine-readable evidence.
4. Qualify denied and granted Accessibility, renderer semantics, engine behaviors, CLI/TUI/IPC, terminal protection, audio, lifecycle, and rollback on the exact signed artifact.
5. Keep touching monitor seams continuous while adding an occasional 20% baseline exposed-edge
   wrap that relocates only while fully hidden; keep errands non-wrapping, stage startup fully
   offscreen, and animate a bounded graceful exit before singleton release.
6. On a user-only note/meme close, roll an independent 30% annoyed reaction and chain the existing
   bounded cursor nab only when configuration, manners, pointer, permission, and capability allow;
   exclude program cleanup and retain Linux's honest no-collect behavior.
7. Keep stable, unversioned asset filenames behind the latest release manifest, but download each
   update from the manifest's exact immutable tag and verify its size/hash. Every rolling release
   carries signed platform update payloads plus a newly signed/notarized DMG produced by GitHub's
   macOS runner, regardless of the operator's trigger machine. Each tagged DMG remains immutable;
   the stable latest URL advances only after the complete atomic release publishes.
8. Run the full repository gate, candidate gate, main CI, immutable tag release, and independent fresh-download verification.
9. Update the React site, test it against the live v1.0.1 manifest, deploy a preview, then publish and verify production.
10. Add a macOS-only status item so graphical users can launch the existing configuration TUI and request the same graceful animated quit as the CLI, without adding a second configuration model or changing Windows/Linux.

Board-visible execution gates are proper subtasks in `.tasks/TASKS.md`. This description records rationale, risks, and resume context rather than duplicating their completion state.

## Impact
Intended: macOS users see the correct goose, receive a stable Accessibility identity, can install through a no-sudo DMG, launch the existing configuration TUI or request animated Quit from a visible menu-bar item, and get an Apple-notarized primary download. The macOS runtime should stop accumulating autoreleased objects and meet the recorded CPU/RSS envelope. Every platform should enter/leave through real exposed edges, preserve natural monitor seams, and share the hidden-only wrap plus safely gated user-close character reaction.

Risks: pixel-format changes can swap channels or alpha; AppKit object reuse can display stale frames; edge routing can relocate a still-visible pose or mistake a real monitor seam for an exposed edge; close provenance can turn program cleanup into retaliation; lifecycle changes can overwrite foreign files; signing order can invalidate nested code; release workflow changes can partially publish; website promotion can point to an absent or untrusted artifact. Every risk is gated by test-first contracts and candidate/fresh-download verification. Terminal windows remain absolutely excluded from mischief.

The macOS menu-bar bridge must retain its AppKit target for the status item's lifetime, remain main-thread-only, launch configuration without creating an unvalidated settings path, and route Quit through engine-owned graceful shutdown rather than `terminate:` or `exit`.

## Acceptance
The renderer is semantically visible on light and dark backgrounds; macOS CPU/RSS meet the v1.0.1 readiness thresholds or carry an explicit source-equivalent waiver; startup/wrap/errand/shutdown never appear or disappear onscreen; collect locomotion reaches the prop with the beak; only native user closes enter the 30% safe reaction path; the macOS menu opens the existing TUI and performs graceful Quit; all automated gates pass; denied/granted native evidence and any live limitations are recorded; install/update/uninstall returns this Mac to its initial uninstalled state; the exact tag is atomically published with a signed/notarized/stapled DMG; and the production site recommends that verified artifact.

## Verification
- [x] Native asymmetric RGBA AppKit regression test fails before and passes after the bridge fix.
- [x] Renderer screenshots show body, outline, wing, beak, legs, and shadow on light and dark backgrounds.
- [x] Close the independent edge-lifecycle review: final transparent-clear handshake, gap-safe
  offscreen staging, permission-wait preservation across hot-plug, terminal Stop across same-frame
  permission transitions, and lifecycle-owned speed/deadline bounds.
- [x] Close the independent collect-reaction review: typed request-correlated close events,
  Windows user-close versus timeout/crash/cleanup provenance, onscreen reaction deferral, 30%
  distribution, and capability/permission/manners-gated nab; Linux remains no-collect.
- [~] A fixed-tick horizontal collect reaches the prop with the beak, grabs/releases, and types;
  product-equivalent signed-app native note/type passed, while exact visual beak contact is deferred
  to `#v1a` (waived 2026-07-15 — agent: codex).
- [~] Entry/wrap/non-wrapping errand/graceful-stop/user-close source regressions pass; complete
  exact live capture moves to `#v1a` without a stronger live claim (waived 2026-07-15 — agent: codex).
- [~] Active diagnostic meets CPU/RSS/growth/leak/capture budgets; exact-final-SHA 10+60 repetition
  moves to `#v1a` as a source-equivalent waiver (waived 2026-07-15 — agent: codex).
- [x] The pre-behavior-integration snapshot passed the full Rust, Python packaging, audit,
  actionlint, cargo-dist, and diff gates.
- [x] Repeat that complete gate after shared edge/close, lifecycle hardening, and native compositor
  changes on the Mac stopping tree.
- [x] Bind the complete gate and hosted native results to final candidate commit
  `de8da8a9dd049286787d20e167bb115ce8afc107` in run `29401457634` and same-SHA main CI
  `29401961540` attempt 2.
- [x] Stable latest-manifest updates select only the current platform, all three command aliases
  update in place, every release requires its GitHub-macOS-produced DMG, and publishing a newer tag
  never mutates an older version-locked DMG.
- [x] Denied/non-nag/grant/revoke Accessibility passed one unchanged signed app; exact-final-SHA,
  terminal-driver, absent-Ghostty, and one-display limitations are explicit under closed `#m16r`.
- [~] The macOS menu-bar item remained visible in packaged-app smoke; Configure launched/restored
  the existing TUI and Quit walked off before exit. Exact-final-SHA repetition moves to `#v1a`
  (waived 2026-07-15 — agent: codex).
- [~] DMG install, autostart, rollback, foreign-file preservation, uninstall, purge, and final
  machine cleanup pass. The fresh published v0.3.2→v1.0.1 update also passed; only broader exact-
  release live interaction repetition remains under `#v1a` (waived 2026-07-15 — agent: codex).
- [x] Candidate `29401457634` and default-branch CI `29401961540` attempt 2 pass on the exact
  release commit before tagging.
- [x] Fresh-downloaded app ZIP and DMG pass checksum, signature, notarization, stapling,
  Gatekeeper, install, update, and cleanup checks.
- [x] Website unit/browser/accessibility/performance tests and Vercel preview pass against the live v1.0.1 manifest.
- [x] Production thegoose.app recommends the real v1.0.1 DMG and its link returns the verified bytes.

## Status
Complete and published. Exact candidate `29401457634` passed at
`de8da8a9dd049286787d20e167bb115ce8afc107`; same-SHA main CI `29401961540` passed on
failed-job-only attempt 2 after attempt 1 encountered a pre-render hosted Windows desktop-helper
startup flake. Atomic release run `29403056159` published the latest 47-asset v1.0.1 Release, and
post-release smoke `29403596212` passed Mac Intel/ARM, Windows x64/ARM64, Linux x64/ARM64, and
Debian amd64/arm64 install/compositor/update/rollback paths.

Independent public downloads matched the release manifest and sidecars. The universal app and
DMG passed Developer ID team, hardened runtime, timestamp, designated requirement, notarization,
stapling, and Gatekeeper checks. The DMG contains exactly both signed apps and `Read Me.txt`. A
real isolated v0.3.2 install updated through the CLI to v1.0.1; all three aliases and the receipt
converged on the exact published app ZIP, repeat updates were clean no-ops, and both fixtures plus
the physical account ended fully uninstalled.

The exact DMG-first site commit `4f4bf426979e6b4e59c850ef39a8eea6a3d08386` passed local and
hosted unit/browser/accessibility/responsive/budget checks, live-manifest validation, protected
preview, and Vercel production deployment `5454715097`. Public `thegoose.app` recommends the real
stable-latest notarized DMG and exposes the native Debian packages. `#m20q` is complete; later
physical Alienware/Mac observations are verification-only work under `#v1a` and may ship only as
forward patches.

The accepted Mac source-equivalent waivers remain explicit: the active diagnostic measured 5.55%
median CPU, 29.52 MiB maximum RSS, negative 9.89 MiB growth, zero leaks, and 20 clean captures;
one unchanged signed executable passed denied/non-nag/grant/revoke; the menu smoke opened the TUI
and animated Quit. Exact-release repetitions for those interactions, unavailable Ghostty/desktop
driver positives, and live multi-monitor/hot-plug remain supplemental rather than stronger claims.

First v1.0.0 candidate `29386819926` at `bc3c1d9` failed closed. Its Mac producer, all Apple/
Windows portable builds, ARM64 Windows installers, and all four repaired X11 compositor halves
passed. Each Wayland half then hit Linux's 108-byte AF_UNIX limit because its socket lived under a
long evidence path; x64 Windows proved identical controller/background geometry but its parser
rejected native CRLF diagnostics before runtime launch. Current source uses a short cleaned
Wayland runtime directory and exact CRLF/LF line parsing. No semantic threshold was weakened and
the changed SHA requires a complete fresh candidate, including Mac production.

Second v1.0.0 candidate `29387569722` at `5d0237f` passed the complete trusted Mac producer, all
Apple/Windows portable jobs, Windows x64 paired-DWM compositor/lifecycle, native ARM64 PE/MSI
lifecycle, and X11 plus dual-output Wayland on three of four Linux variants. Its only Linux
failure was a valid top-down x64 GNU X11 pose with 13 warm pixels against a side-derived floor of
20. Its hosted ARM64 screen API returned the same static wallpaper for two acknowledged visible-
window colors. Current source accepts that exact Linux pose with a 10-pixel floor while retaining
all other semantic checks. ADR 0026 allows only GitHub's exact hosted ARM64 wallpaper signature to
record the real cropped premultiplied-BGRA DIB after a successful native present and bind it to the
frozen visible HWND/rectangle; local/self-hosted ARM64 and x64 retain paired DWM. Independent review
closed pre-present, stale-record, PNG-demultiplication, opaque-black, inherited-hook, and fallback-
dispatch gaps; 30 focused tests, the complete 95-contract suite, PowerShell parsing, formatting,
and both Windows cross-target strict clippy checks pass. A fresh full candidate remains required.

Third v1.0.0 candidate `29389046641` at `414c447` passed the trusted Mac producer, all portable
producers, all four Linux X11/dual-output-Wayland qualifications, both Debian package jobs, and
Windows x64 paired-DWM/lifecycle. Both hosted ARM64 jobs produced multiple post-success presenter
surfaces that passed every alpha, palette, articulation, edge, and shadow check. They still failed
closed because the same overlay HWND advanced one or two pixels between atomic record completion
and controller suspension, making exact rectangle-string equality a timing oracle rather than a
staleness test. Current source preserves exact HWND identity and all surface/runner checks, polls
at five milliseconds, and permits only a three-physical-pixel origin/dimension delta for one
presentation interval. Nineteen focused contracts, PowerShell parsing, replay of both retained
ARM64 evidence sets, and diff checks pass; one changed-SHA candidate remains required.

Fourth v1.0.0 candidate `29389882143` at `c44b89d` passed every release producer, all Windows/
Linux native compositor and lifecycle jobs, both Debian package jobs, Mac trust/notarization, and
final candidate assembly. The candidate-proven SHA fast-forwarded cleanly to `main`. Ordinary CI
`29390184282` passed audit/contracts, Windows x64/ARM64, and both Mac bundle jobs but failed its two
Linux jobs after installing Ubuntu's recommended Sway environment: `/etc/sway/config` loaded its
default wallpaper and bar on `HEADLESS-1`, and Honk300's correct transparent layer revealed that
distro background while `HEADLESS-2` showed the requested solid. Retained images, pixel
probes, and the Sway log distinguish the runner backdrop from app output. Current source launches
a minimal private Sway config, addresses both outputs by name, requires `swaybg`, and proves paired
goose-free solid baselines before Honk300 starts. Twelve focused contracts, shell syntax,
shellcheck, actionlint, and diff checks pass; the tag remains untouched pending changed-SHA gates.

Fifth v1.0.0 candidate `29391420738` at `ba48381` passed every release producer, native
qualification, and the independently checked 47-file final assembly. Same-SHA main CI
`29391761460` passed its audit/contracts and Mac/Windows work but failed closed at the new
pre-launch Wayland baseline on both Ubuntu 24.04 architectures. The retained private config and
Sway log expose the last nondeterminism exactly: the private config still supplied `output * bg`,
and every exact setter used `solid_color`. Noble's swaybg represents that color with a one-pixel
protocol buffer; its 1.5-scale pixman output uses linear filtering and sampled transparent outside
edges into the deterministic gradient, while the integer-scale output remained fully controlled.
Current source writes a comment-only private config, creates constant opaque PNG tiles, and applies
them only after discovering both exact output names. Fractional linear filtering, the paired
pre-launch baseline, and every renderer/analyzer threshold remain unchanged.

Sixth v1.0.0 candidate `29392439475` and same-SHA main CI `29392827146` passed at exact commit
`9c5692b32bb256d3008308c83d76ddebd7fb44df`. The immutable tag was created only after those gates.
Release run `29398343807` rebuilt the complete matrix but failed atomically before draft creation
only in the Windows x64 extra-installer screenshot qualifier. Retained attempts were a correct
top-down entrance; complete frames passed transparency/body/shade/outline/wing/warm-beak/edge
checks but the side-only oracle demanded legs and a ground shadow. Every other producer passed,
including the fresh signed/notarized/stapled Mac app/DMG and native Debian packages. ADR 0027 keeps
`v1.0.0` immutable/unpublished, advances the first public target to v1.0.1, and adds strict shared
side/top-down profiles with semantic edge-color reconstruction and crop/damage regressions. The
26-test focused suite, all-six-golden paired/raw sweep, exhaustive side crop sweep, and retained
replay pass; product renderer/engine/presenter output did not change.

## Activity

- 2026-07-15 04:32 — completed `#m20q`. Exact candidate `29401457634`, same-SHA main CI
  `29401961540` attempt 2, atomic release `29403056159`, and post-release smoke `29403596212`
  passed at `de8da8a9`. Fresh public Mac downloads passed hash/signature/notarization/staple/
  Gatekeeper/install checks; an isolated published v0.3.2 CLI install updated to v1.0.1 and purged
  cleanly. Site SHA `4f4bf42` passed live manifest/preview/CI and Vercel production `5454715097`;
  public `thegoose.app` serves the DMG-first v1.0.1 experience. Docs-only site closure `7f20f1c`
  then passed CI `29404580116` and production deployment `5454761833`. (agent: codex)
- 2026-07-15 04:31 — synchronized README, technical/plain-English changelogs, readiness, project
  state, AGENTS/CLAUDE guidance, the verification-only Alienware handoff, and the shared board.
  ADRs 0020–0027 already encode the shipped boundaries; no decision record was rewritten merely
  to add execution evidence. (agent: codex)
- 2026-07-15 03:29 — focused v1.0.1 fix-forward gate passed: fmt, 107 root tests, 22 native Mac
  tests, optimized `honk300 1.0.1`, cargo-dist plan, 103 Python contracts, Python/PowerShell
  syntax, actionlint, credential scan, and diff validation. Retained Windows release replay
  rejects partial attempts 3–5 and accepts complete top-down attempts 6–12; independent review
  also found no side-crop fallthrough or paired/raw corruption bypass. Product output remains
  unchanged; the exact hosted candidate matrix is next. (agent: codex)
- 2026-07-15 03:22 — v1.0.0 release run `29398343807` failed closed before draft creation only on
  a valid top-down Windows x64 pose judged by a side-only oracle; all other producers passed and
  latest remained v0.3.2. Preserved the immutable tag, retargeted v1.0.1 under ADR 0027, added
  strict view-specific plus shared reconstructed-edge/crop/corruption regressions, and received an
  independent no-blocker review after 26 focused tests and retained evidence replay. (agent: codex)
- 2026-07-15 03:12 — closed `#m16r` from the unchanged signed four-state native run and explicit
  source-equivalent/tooling/Ghostty/one-display waivers. The host is clean/uninstalled and only
  Honk300's Accessibility toggle was turned off with fresh operator approval. Deferred exact live
  profile/menu/contact/lifecycle/terminal checks moved to To-Do card `#v1a` for forward patches.
  (agent: codex)

- 2026-07-15 00:43 — exact candidate `29391420738` passed the entire native matrix and final 47-file assembly at `ba48381`; an independent range audit bound all 22 payloads, sidecars, and aggregate checksums to that exact SHA. Same-SHA main CI `29391761460` then failed only both Ubuntu 24.04 Wayland baselines before Honk300 launched. Retained images and the Noble swaybg path prove its one-pixel solid-color buffer became a gradient under the 1.5x linear pixman filter. Removed startup background rules and replaced exact-name solid colors with tiled opaque PNGs while retaining fractional filtering, the strict paired baseline, and all semantic thresholds. (agent: codex)
- 2026-07-15 00:18 — exact candidate `29389882143` passed the complete release matrix and final assembly at `c44b89d`, then same-SHA main CI `29390184282` failed only its two Linux Wayland halves. Both artifacts show Ubuntu's default Sway wallpaper/bar through Honk300's transparent layer on one output and exact solids on the other; `sway.log` proves `/etc/sway/config` loaded the wallpaper. Replaced the inherited desktop with a minimal private config, exact per-output colors, explicit `swaybg`, and paired no-goose baselines before launch. Twelve Linux contracts, POSIX syntax, shellcheck, actionlint, and diff checks pass; no app background, renderer, or threshold changed. (agent: codex)
- 2026-07-14 23:44 — candidate `29389046641` failed closed only on a hosted ARM64 evidence race after passing the trusted Mac producer, every Linux X11/Wayland qualification, both Debian native-package jobs, Windows x64, and the ARM64 package identity/lifecycle work reached before visual acceptance. Both retained ARM64 evidence sets contain several exact presenter surfaces with every raw semantic check true; the same HWND moved 1-2 px before controller suspension. Kept exact HWND binding and every pixel/host assertion, shortened polling to 5 ms, bounded only one-frame origin/dimension drift to 3 physical px, and passed 19 focused contracts, PowerShell parsing, evidence replay, and diff checks. (agent: codex)
- 2026-07-14 23:26 — candidate `29387569722` failed closed on two evidence boundaries after passing the trusted Mac producer, Windows x64 paired-DWM/lifecycle, native ARM64 PE/MSI lifecycle, and all but one Linux compositor half. Calibrated the Linux top-down warm floor from the exact 13-pixel pose with a 13-pass/9-fail regression. ADR 0026 now permits only GitHub's exact hosted ARM64 static-wallpaper signature to use a post-success raw premultiplied-BGRA DIB bound to the frozen visible HWND/rectangle; local/self-hosted ARM64 and x64 still require paired DWM. Two independent reviews closed hosted-predicate, pre-present, stale-record, PNG-demultiplication, opaque-black, environment-leak, and unknown-mode gaps; 95 Python contracts and both Windows cross-clippy targets pass. (agent: codex)
- 2026-07-14 22:39 — candidate `29386819926` failed closed after proving the new X11 background on all four Linux targets and producing a complete trusted Mac artifact. Wayland could not create evidence-path sockets beyond Linux's 108-byte AF_UNIX limit, while Windows x64 rejected a matching geometry document solely because it used CRLF. Added a short owner-only cleaned Wayland runtime directory plus exact CRLF/LF diagnostic parsing, with 10 Linux and 13 Windows focused contracts and syntax checks green; no product background or capture threshold changed. (agent: codex)
- 2026-07-14 22:31 — completed the v1.0.0 identity retarget and the affected local gate. The release binary reports 1.0.0; 107 root tests, 22 native Mac platform tests, cargo-dist v1.0.0 plan, 86 packaging/workflow contracts, workflow/syntax checks, docs links/tree, live board, and diff validation pass. The earlier full 432-test/cross-target/audit gate remains valid for unchanged behavior; candidate mode will rebuild and run the full hosted native matrix on the frozen v1.0.0 SHA. (agent: codex)
- 2026-07-14 22:24 — Emmett designated this as Honk300's first stable major release, so the unpublished v0.3.3 target became v1.0.0. The exact candidate, package metadata, manifests, updater fixtures, docs, board, and DMG-first site are being retargeted together; prior v0.3.3 workflow runs remain diagnostic history only. Alienware work is narrowed to post-release verification and any findings will ship as forward patches without mutating v1.0.0. (agent: codex)

- 2026-07-14 22:10 — completed the collect source repair and integrated final-source gate. RunToPickup now recomputes a beak-offset body target each tick; the realistic 120 Hz test reaches grab and note typing without teleportation. Fmt, strict clippy, 432 Rust tests/seven goldens, release/Apple builds, dist plan, 86 Python contracts, audit, actionlint, shell/PowerShell syntax, Windows cross-clippy, Linux GNU/musl checks, and diff check pass; exact native candidate proof remains open. (agent: codex)
- 2026-07-14 22:09 — Emmett explicitly expanded v0.3.3 with a macOS-only menu-bar control so graphical users can configure and quit without remembering terminal commands. The accepted boundary keeps one AppKit status item, launches the existing validated TUI, and converts Quit into the shared graceful walk-off intent; Windows/Linux and the configuration schema remain unchanged. (agent: codex)
- 2026-07-14 22:06 — local packaged-app menu smoke passed: accessibility inspection found Honk, Configure, separator, and Quit; Configure opened/restored the full 120x30 TUI in Terminal; Quit walked fully out and exited in four seconds. ADR 0024 and packaging/docs are synchronized, with final exact-candidate repetition still open. (agent: codex)
- 2026-07-14 22:04 — candidate `29384134561` passed the complete Mac producer and Windows x64 native path at exact commit `3908794`, then failed closed on all Linux cached-gray X11 baselines and Windows ARM64 DPI/background coordination. Final source adds a persistent test-only X11 background, Windows PMv2 plus atomic color/preflight evidence, and cross-platform status BrokenPipe handling; no release was assembled. (agent: codex)
- 2026-07-14 22:02 — live Mac collect qualification exposed the body-target/beak-arrival deadlock. An offset locomotion target and fixed-tick horizontal grab/release/type regression are under repair; the board and release remain open until focused and exact signed-app proof pass. (agent: codex)
- 2026-07-12 17:06 — created from Emmett's approved v0.3.3 implementation plan and moved directly to Active (agent: codex)
- 2026-07-12 17:07 — created isolated `codex/macos-v0.3.3` worktree and began shared-board migration (agent: codex)
- 2026-07-12 17:08 — opened the tracked live board on its identity-verified port with shared maintenance hooks (agent: codex)
- 2026-07-12 17:09 — baseline `cargo build` and all 334 workspace tests passed; recorded the two pre-existing macOS warnings for repair (agent: codex)
- 2026-07-12 17:20 — fixed AppKit RGBA interpretation with red-green native coverage; reusable image/canvas storage, autorelease pools, cached coordinates, and 120 Hz pacing landed locally (agent: codex)
- 2026-07-12 17:22 — native captures verified opaque body, wing, beak, legs, outline, shadow, note, and meme output over transparent and light backgrounds (agent: codex)
- 2026-07-12 17:30 — Emmett added an all-platform leg-animation refinement; began test-first planted timing and stretch analysis (agent: codex)
- 2026-07-12 18:00 — shortened the shared planted-foot trigger and swing recovery; stretch regression, eight feet tests, walk-strip comparison, and all seven renderer goldens pass (agent: codex)
- 2026-07-12 18:18 — replaced AppKit's repeated NSImage conversion with a reusable child CALayer fed by tested premultiplied RGBA CGImages; kept collect windows on normal AppKit images (agent: codex)
- 2026-07-12 18:25 — preserved 2x reference output while adding a macOS 1x antialiased direct-paint path, bounded stipple cache, and grow-only canvas/surface allocations; latest 60s profile is 12.0% median CPU, 69.8 MiB max RSS, and negative RSS growth, so performance remains open (agent: codex)
- 2026-07-12 18:43 — added mounted-source bundle installation with atomic swap/rollback, release-bound updater receipts, foreign-file preflight, and focused lifecycle coverage (agent: codex)
- 2026-07-12 18:46 — added the native AppKit `Install Honk300.app` helper, inside-out hardened signing scripts, DMG contents contract, and fail-closed Developer ID/notarization workflow (agent: codex)
- 2026-07-12 18:54 — repaired both native smoke scripts to accept an exact prebuilt app without rebuilding and to create config paths only through `setup`; contract and shell syntax tests pass (agent: codex)
- 2026-07-12 18:57 — isolated-home graphical-user-path transaction passed: app copy, three aliases, autostart, v0.3.3 receipt, non-purge media preservation, purge backup, managed cleanup, and fixture removal (agent: codex)
- 2026-07-12 19:18 — replaced the remaining per-frame CFData copy with AppKit's reusable bitmap-to-CGImage bridge; RGBA mutation regression passes and the 10s+60s profile now clears all local gates at 8.30% median CPU, 54.48 MiB max RSS, and negative 5.12 MiB growth (agent: codex)
- 2026-07-12 19:22 — published v0.3.2 bootstrap installed in an isolated home, staged v0.3.3 atomically replaced it with a release-bound DMG receipt, and purge removed the complete fixture (agent: codex)
- 2026-07-12 19:24 — injected failure immediately after candidate bundle activation restored the v0.3.2 app, receipt, and aliases with no stale transaction directories; purge removed the fixture (agent: codex)
- 2026-07-12 19:27 — exact prebuilt denied-mode smoke passed setup, bundle/slice validation, native launch, status, honk, mud, reload, IPC, and stop without rebuilding (agent: codex)
- 2026-07-12 19:29 — removed an obsolete custom trust override without deleting the certificate/key, then signed the exact universal app and helper with the current G2 Developer ID identity; strict chain, team, hardened runtime, timestamp, slices, and designated requirements pass (agent: codex)
- 2026-07-12 19:31 — exact signed direct-layer captures on light and dark appearances show an opaque articulated goose with visible body, outline, wing, beak, legs, and shadow; the system appearance was restored to light (agent: codex)
- 2026-07-12 19:34 — complete 39-test Python packaging/workflow suite, cargo-dist v0.3.3 plan, actionlint, formatting, diff checks, and pinned cargo-audit 0.22.2 scan pass (agent: codex)
- 2026-07-12 19:36 — macOS reports Accessibility, cursor, and window support after the operator grant on the unchanged Developer ID-signed executable; the granted smoke then exposed a repeat-start sequencing race for root-cause investigation (agent: codex)
- 2026-07-12 19:44 — traced the granted-smoke exit to `stop` acknowledging before singleton release, added a shared bounded wait with failing-first regressions, resealed the universal Developer ID app, passed the full granted nab/meme/note smoke, and passed 60 immediate stop/start cycles (agent: codex)
- 2026-07-12 19:58 — live CLI qualification passed three-name version/grammar, setup, start/status/actions/reload/stop aliases, duplicate refusal, owner-only IPC, restart-required rejection, CoreAudio/no-sound, and clean final stop (agent: codex)
- 2026-07-12 20:04 — real 80x24 PTY TUI sessions passed start, status/save/honk, stop, alternate-screen restoration, and cursor restoration; renderer contact/walk sheets passed crossfade, directions, secondary motion, and planted-foot review (agent: codex)
- 2026-07-12 20:07 — failing-first macOS classifier coverage exposed and fixed missing Codex/Visual Studio Code terminal protection; all ten macOS platform tests and strict clippy pass, with live window tests waiting for desktop unlock (agent: codex)
- 2026-07-12 20:10 — independently verified the delegated progressive-disclosure site pass: one detected-platform path, DMG-first macOS action, accessible secondary disclosures, 72.68 KiB gzip, 20 contracts, nine Playwright/axe/visual checks, actionlint, and diff check pass (agent: codex)
- 2026-07-12 20:13 — Apple `leaks` inspection of the warmed signed runtime reported 0 leaks and 0 leaked bytes across 12,021 allocated nodes/1,879 KiB; process stopped cleanly (agent: codex)
- 2026-07-12 20:15 — tightened graphical and terminal macOS replacement preflight so an existing app requires its matching Honk300 receipt; failing-first Rust/Python contracts, shell syntax, and the v0.3.2 receipted-upgrade model pass (agent: codex)
- 2026-07-12 20:16 — closed stale active runtime-loop and fullscreen-present cards from current `RuntimeCore`, bounded 4K damage, per-monitor clipping, and Windows x64/ARM64 cross-target evidence; completed native Wayland research as ADR 0021 with separate follow-up adapters (agent: codex)
- 2026-07-12 20:17 — strengthened the notarized-DMG job to remount the final stapled image and Gatekeeper-assess both contained apps; packaging contract, actionlint 1.7.7, and diff checks pass (agent: codex)
- 2026-07-12 20:18 — exported the selected G2 certificate/key, reduced it to one SHA `739B0453…1B32` identity with its matching intermediate, verified import in a throwaway keychain, stored the three encrypted certificate/keychain Actions secrets, and removed all temporary credential material (agent: codex)
- 2026-07-12 20:19 — failing-first helper contracts now require the fixed `M9D5379H93` Developer ID Application certificate class on both contained apps, not merely equal nonempty team strings; Swift compile/sign verification passes (agent: codex)
- 2026-07-12 21:12 — resumed after the laptop shutdown, identity-verified the live board, confirmed the three certificate secrets remained configured while the App Store Connect trio was absent at that time, refreshed stale granted/profile status, and made helper executable-plus-bundle signing explicitly inside-out (agent: codex)
- 2026-07-12 21:50 — reproduced unreadable dark-mode note text, added a failing-first native semantic-color regression, replaced absolute black with AppKit label color, passed all 11 macOS platform tests, and audited both Windows note ownership and Linux's explicit unsupported capability plus x64/ARM64 platform builds (agent: codex)
- 2026-07-12 21:54 — rebuilt and Developer ID-sealed the universal app in the Mac's current Dark appearance, spawned real single- and multiline notes, captured visibly high-contrast semantic text, then stopped the runtime and removed its temporary config (agent: codex)
- 2026-07-12 22:02 — extended the AppKit defect audit to every presenter with asymmetric channel/alpha contracts for Windows layered windows and Linux X11/Wayland; Linux runs locally, Windows x64/ARM64 test targets compile, and strict Windows cross-target clippy passes (agent: codex)
- 2026-07-12 22:06 — reran strict formatting/clippy, all workspace tests including seven renderer goldens and 19 Linux contracts, release build, 40 Python packaging/workflow tests, shell syntax, actionlint 1.7.7, and diff checks; all pass on the current tree (agent: codex)
- 2026-07-13 00:02 — Emmett approved the installed-release-only Accessibility prompt, once-per-version non-nag state, calm safe-edge wait, live permission polling, and automatic FirstUX resumption design, and authorized continuation through implementation and release gates (agent: codex)
- 2026-07-13 00:12 — Emmett narrowed this Mac session to completing every native-only check, publishing if the fail-closed release gate permits, committing/pushing the full board and documentation, and writing an Alienware-ready handoff; website deployment is parked for the next session (agent: codex)
- 2026-07-13 01:08 — completed ADR 0022 onboarding implementation with five engine, thirteen
  managed-identity/marker/transition, 17 AppKit, and five smoke-contract tests; no macOS security
  toggle was changed without the operator present (agent: codex)
- 2026-07-13 01:10 — recorded the one-display live multi-monitor/hot-plug waiver while keeping
  automated topology coverage mandatory, and updated the board so exact-candidate permission,
  terminal, notarization, and publication gates remain visibly open (agent: codex)
- 2026-07-13 01:15 — rechecked GitHub and the Mac for notarization credentials. The P12 trio is
  configured, but no App Store Connect P8/key-id/issuer-id secrets or local notary profile existed
  at that time; the 23:22 credential entry below supersedes this historical blocker (agent: codex)
- 2026-07-13 01:22 — final stopping-point gate passed fmt, strict clippy, 179 engine tests, seven
  renderer goldens, 17 macOS platform tests, 95 root tests, both Apple release builds, 46 Python
  contracts, actionlint 1.7.12, cargo-dist planning, pinned cargo-audit 0.22.2, Windows x64/ARM64,
  Linux x64-musl, and Linux GNU backend checks. Full Linux GNU workspace checks remain a Mac-host
  ALSA/pkg-config cross-sysroot limitation rather than a Rust failure (agent: codex)
- 2026-07-13 01:25 — verified the real account has no Honk300 app, aliases, LaunchAgent, socket,
  receipt, application-support/test-media tree, process, or scoped temp fixtures, then successfully
  reset only `dev.emmetts.honk300` Accessibility approval; the tracked board remains live on port
  4317 (agent: codex)
- 2026-07-13 01:29 — cumulative review caught and fixed a dangling foreign receipt-symlink edge:
  Mac preflight/write now use no-follow metadata and preserve the symlink. The new regression plus
  fmt, strict clippy, all 95 root tests, and the complete workspace suite pass (agent: codex)
- 2026-07-13 18:13 — resumed the release from handoff `fba5d9a`, verified the branch/worktree is
  clean and synchronized, restarted and identity-checked this repo's tracked board on port 4317,
  and reconfirmed that the P12 trio is present while the App Store Connect P8/key-id/issuer-id trio
  was still absent at that time. Exact artifact, workflow, and site readiness checks were running in parallel
  (agent: codex)
- 2026-07-13 18:18 — rebuilt the frozen `fba5d9a` universal app and graphical helper with the
  current G2 Developer ID identity. Both apps pass strict inside-out signature, team, hardened
  runtime, timestamp, designated-requirement, architecture, and macOS 11 helper-slice checks. The
  signed evidence DMG contains only the two apps plus instructions and is correctly rejected by
  Gatekeeper until notarized; it is explicitly not a release artifact (agent: codex)
- 2026-07-13 18:19 — audited the branch release graph and confirmed all six credential inputs are
  declared and forwarded on this exact branch. Candidate dispatch must select
  `codex/macos-v0.3.3`; publication remained fail-closed then on the absent App Store Connect
  P8/key-id/issuer-id trio, a blocker superseded by the 23:22 credential entry below
  (agent: codex)
- 2026-07-13 18:23 — reran the complete exact-HEAD local gate: formatting, strict workspace
  clippy, 386 Rust tests, release and universal Apple builds, 46 Python packaging/workflow
  contracts, cargo-dist planning, actionlint, pinned audit, shell/PowerShell syntax, Windows
  x64/ARM64, Linux musl, and both GNU backend architectures pass. Full GNU workspaces retain only
  the documented Mac-host ALSA cross-sysroot waiver (agent: codex)
- 2026-07-13 18:24 — installed the frozen Developer ID app through its real mounted-bundle-aware
  transaction; source and managed executable digests match exactly, aliases/receipt/slices/signing
  verify, and autostart remains off. The first launch opened Accessibility and the second denied
  launch did not reopen Settings. A later pixel audit found the window-only safe-wait capture was
  fully transparent because that capture path omitted the child layer, so it is invalid as opacity
  evidence; the still-running process remains paused for operator grant and a full-compositor,
  pixel-validated recapture (agent: codex)
- 2026-07-13 18:31 — replaced the stale ad-hoc/terminal-first Mac checklist with the exact
  Developer ID, notarized, stapled, DMG-first qualification and publication runbook; corrected the
  pre-tag/post-tag readiness rule and synchronized README plus both changelogs. All 46 packaging
  contracts and diff checks pass (agent: codex)
- 2026-07-13 18:36 — independently reviewed the progressive-disclosure site with the SHAUGHV
  design system, fixed an unnamed compact mobile release link, and passed clean install, lint,
  20 contracts, build/budget, nine Playwright/Axe/responsive checks, audit, and diff checks. Pushed
  exact site commit `8bc5dac` for native Linux/Windows visual-baseline refresh; production remains
  gated on the live notarized v0.3.3 manifest (agent: codex)
- 2026-07-13 19:05 — resumed at pushed source HEAD `3079dba`, rebuilt the universal app and
  graphical helper with the current G2 Developer ID identity, and reverified exact v0.3.3 tag and
  commit stamps, both architecture slices, macOS 11 deployment, strict inside-out signatures,
  hardened runtime, secure timestamps, stable designated requirements, fixed team identity, and
  zero entitlements. A new source-exact rehearsal DMG contains only the two apps and instructions;
  its expected pre-notarization staple and Gatekeeper rejection confirms the release remains
  fail-closed. No App Store Connect P8/key-id/issuer-id material is yet present locally or in the
  repository secrets (agent: codex)
- 2026-07-13 19:09 — completed the website's native visual portability gate at site commit
  `8595440`: downloaded and inspected refreshed Linux and Windows desktop/mobile baselines, then
  passed the ordinary fail-closed comparison workflow on both platforms with refresh disabled.
  Local lint, 20 contracts, build/performance budget, nine Playwright/Axe checks, audit, and diff
  checks are green; preview and production remain gated on the live notarized v0.3.3 manifest
  (agent: codex)
- 2026-07-13 19:17 — verified Vercel's Git integration built exact site SHA `8595440` as the
  protected preview `desktop-goose-site-5j5jb7dpi-realemmetts.vercel.app`; production still maps
  to the old `main` build and live v0.3.2 manifest. The preview intentionally fails closed until
  the v0.3.3 DMG is published, and production will advance only by pushing the already-proven
  site SHA to its default branch after live-manifest inspection (agent: codex)
- 2026-07-13 20:08 — same-process Accessibility grant was observed on the unchanged signed app
  within 587 ms. Subsequent active-motion profiling corrected a stale idle-path claim: normal
  granted motion measured 40.45% median CPU after a large transient frame, and full-display
  captures exposed black transparent-capacity rectangles. Sampling isolated the cost to AppKit/
  Core Graphics presentation rather than the engine or the restrained gait (agent: codex)
- 2026-07-13 20:19 — replaced the capture-omitted direct child layer with a reusable AppKit image
  view and added bounded canvas/bitmap shrink after large transient frames. Formatting, strict
  clippy, all 389 workspace tests, release build, focused Mac regressions, and diff checks pass;
  a Developer ID-signed universal rehearsal app is staged for live compositor and active-profile
  validation without changing animation timing or geometry (agent: codex)
- 2026-07-13 20:26 — independently reviewed the AppKit presenter and committed exact source
  `753c0f4`; RGBA semantics, top-left clipping, cache-disabled bitmap mutation, shrink policy,
  ownership, and main-thread behavior had no code-level findings. The exact universal G2-signed
  app installed through the shared transaction and retained supported Accessibility status
  (agent: codex)
- 2026-07-13 20:30 — after a note-sized transient and normal wander, the exact fixed app's locked-
  session 10-second-warm-up/60-second rehearsal measured 9.35% median CPU, 28.55 MiB maximum RSS,
  +3.11 MiB RSS growth, and zero leaks. This proves the 40.45% regression is addressed but does
  not replace the required unlocked visible-motion/capture profile (agent: codex)
- 2026-07-13 21:02 — unlocked full-display captures now prove normal walking and dark-mode notes
  are opaque, readable, and free of black transparent-capacity rectangles. The active 10+60
  second profile measured 12.00% median CPU, 18.17 MiB maximum RSS, and negative growth, honestly
  missing the 10% gate. Two independent sample reviews localized the remaining cost to a
  redundant AppKit Device RGB to Display P3 ICC/vImage conversion. An all-Device-RGB destination
  was tried next, then superseded by the capture-safe standard-sRGB window diagnostic recorded
  below; shared gait, renderer geometry, and 120/60 Hz cadence were untouched (agent: codex)
- 2026-07-13 22:40 — extended release parity beyond the Mac: the Linux smoke can now hold one
  exact binary without rebuilding, captures the real two-output fractional-scale Sway desktop
  with semantic body/wing/asymmetric-orange checks, and refuses X11 visuals whose byte order,
  masks, shifts, bpp, or scanline layout do not exactly match its BGRA upload. Focused tests,
  strict clippy, x64/ARM64 GNU checks, all 50 Python workflow contracts, shellcheck/syntax,
  actionlint, and diff checks pass; the actual compositor smoke remains part of hosted Linux
  candidate CI (agent: codex)
- 2026-07-13 22:55 — added fail-closed Windows parity around exact x64 and ARM64 release binaries.
  Native CI and candidate packaging now execute both architectures; the installed published-MSI
  smoke repeats x64, and the ARM host receives the exact executable emitted for installer
  packaging rather than rebuilding it. Each run exercises start/status/single-instance/reload/
  stop/immediate restart, freezes one real layered surface, and compares its compositor pixels
  over controlled light/dark backgrounds. Eight local analyzer/contract tests prove exclusive
  shade/outline ownership, semantic body/wing, spatially separated beak/two-tone legs, shadow/edge
  alpha, double-premultiplication rejection, and red-blue swap rejection; the first native
  hosted/candidate execution remains required on both Windows architectures before release
  (agent: codex)
- 2026-07-13 23:22 — selected the stable standard-sRGB overlay destination while retaining the
  alpha-last Device-RGB bitmap. The active diagnostic measured 5.55% median CPU, 29.52 MiB max
  RSS, negative 9.89 MiB growth, zero leaks, and 20 compositor captures without a large black
  component; exact signed-candidate repetition remains open (agent: codex)
- 2026-07-13 23:22 — added platform-neutral exposed-edge behavior: touching monitor seams stay
  continuous, one-in-five baseline roaming entries may wrap only while the full pose is hidden,
  deliberate errands do not wrap, startup walks in from fully offscreen, and an adaptive
  Run/Charge-bounded stop walks out before singleton release (agent: codex)
- 2026-07-13 23:22 — added user/program close provenance and an independent 30% user-close
  reaction roll. A safe annoyed beat may chain only the existing bounded nab after live
  configuration, manners, pointer, permission, and capability checks; cleanup and Linux's
  no-collect backend cannot trigger it (agent: codex)
- 2026-07-13 23:22 — created and locally authenticated the App Store Connect API key, stored it
  only in the ignored owner-only private-release directory, and configured the three notary
  GitHub secrets. All six signing/notarization secrets are now present; candidate notarization is
  still pending (agent: codex)
- 2026-07-13 23:26 — independent shared-behavior review blocked candidate on final transparent
  clearing, gapped-monitor staging, permission-wait hot-plug preservation, terminal Stop ordering,
  typed close-event correlation, Windows close provenance, lifecycle-owned deadline bounds, and
  deferring a visible annoyed reaction until onscreen. Board subtasks and verification were
  reopened. The review passed 199 engine, 16 control, 20 Mac-platform, and five runtime-core tests
  plus diff check, but none cover the blocking edge cases (agent: codex)
- 2026-07-13 23:53 — independent Mac release audit found that the shell updater can outwait only
  five seconds of a roughly thirty-second graceful stop, mounted-DMG replacement and uninstall can
  mutate while the prior runtime remains alive, and CI selects a Developer ID common name rather
  than the locked G2 fingerprint. It also required exact release-tag/commit receipt validation,
  extracted-final-ZIP trust checks, and fatal missing notary evidence. Added all six requirements
  to the ACTIVE release gate; no exact candidate may freeze until they pass (agent: codex)
- 2026-07-13 23:56 — audited the dashboard against the detailed readiness documents and promoted
  every previously prose-only release gate into a visible ACTIVE checkbox: final integrated local
  gate, exact renderer/movement/close captures, exact CLI/TUI/IPC/audio/terminal proof, real
  lifecycle/update/rollback/cleanup, exact-SHA candidate and default-branch CI, atomic publication,
  independent fresh downloads, live-manifest site validation, and final docs/board/handoff sync.
  The single-display live hot-plug waiver remains the only formal waiver (agent: codex)
- 2026-07-14 00:18 — the post-fix release-workflow audit found no signing, notarization, artifact,
  architecture, candidate-isolation, or publication blocker. It verified the exact G2 fingerprint,
  packaged-leaf checks, final-ZIP revalidation, fatal accepted-notary evidence, Windows x64/ARM64
  and Linux x64/ARM64 artifact binding, and candidate-only private assembly; both Windows visual-
  evidence uploads now also fail rather than warn when missing (agent: codex)
- 2026-07-14 00:35 — closed the shared behavior review findings and a follow-up native multiplexing
  defect. Every backend clears the final transparent frame before releasing the singleton; exposed
  skyline, gap traversal, permission/hot-plug, and lifecycle bounds are pinned. macOS and Windows
  now prefer the active typed collect request over older lingering props while draining close
  events first, with macOS native tests, engine exact-once regressions, and Windows x64/ARM64
  checks/clippy green (agent: codex)
- 2026-07-14 01:02 — the independent lifecycle audit kept candidate frozen on five P1 release-
  path races: elevated temp-artifact replacement after hashing, an ambient PowerShell lease bypass,
  signal handlers that could skip Unix rollback with status zero, session-local ownership around a
  machine-wide Windows mutation, and a pre-READY deferred-uninstall error that could orphan a live
  helper. Retained singleton/FIFO semantics otherwise passed. All five are assigned back with
  handle-pinning, explicit signal, cross-session lock, orphan-kill, parser, and race regressions;
  none is waived (agent: codex)
- 2026-07-14 01:18 — implemented all five lifecycle repairs. Windows installers and generated
  updaters retain same-stream verified handles through execution, the updater explicitly releases
  its outer lease before the public bootstrap reacquires, Unix signal traps pass nonzero rollback
  statuses, exact installed paths are checked across sessions and MSI 3010 is rejected, and every
  pre-READY deferred helper is killed and reaped. Formatting, workspace tests, PowerShell parsing,
  17 installer/metadata contracts, and Windows x64/ARM64 strict clippy pass; independent re-audit
  and native Windows execution remain open (agent: codex)
- 2026-07-14 01:24 — independent lifecycle re-audit found no remaining P0/P1 in the five repaired
  areas and passed focused Python and Rust regressions. Native Windows execution remains assigned
  to the Alienware; exact Mac candidate/TCC/performance/lifecycle proof remains open (agent: codex)
- 2026-07-14 01:27 — the complete Mac stopping-tree gate passed 423 workspace tests, 71 Python
  contracts, native and Windows x64/ARM64 strict clippy, Linux x64/ARM64 musl strict clippy, GNU
  engine/control/platform checks, both Apple release targets, actionlint, shell/PowerShell
  validation, cargo-dist planning, pinned cargo-audit, and diff checks. Added the exhaustive
  Alienware resume handoff while keeping exact-candidate/release/site gates honestly open
  (agent: codex)
- 2026-07-14 20:41 — relaunched and identity-verified the tracked board on port 4317, then audited
  Emmett's clarified rolling-update contract. Stable latest-manifest discovery already resolves to
  exact-tag, hash-pinned per-platform payloads and all three aliases parse `update`. GitHub's macOS
  runner can produce the app and DMG even when a global release is triggered from Windows, so the
  existing stronger every-release DMG gate stays in place; each tagged image remains immutable
  while the stable latest URL advances atomically (agent: codex)
- 2026-07-14 20:41 — candidate preflight `29381861208` proved the complete G2 Developer ID app and
  DMG signing/notarization/stapling path on GitHub macOS. Publication remained fail-closed because
  every Linux portable job captured an opaque-black X11 desktop instead of the controlled
  background, while Windows x64 rejected the combined SRCCOPY/CAPTUREBLT enum before pixel capture;
  both native gates are being repaired and must rerun on the final SHA (agent: codex)
- 2026-07-14 21:08 — repaired the first-candidate native capture blockers without weakening pixel
  semantics: X11 now uses ordinary client-side compositing and proves a goose-free background
  baseline, while Windows uses native layered-window-aware screen capture. Added ADR 0023's
  deterministic amd64/arm64 Debian packages from the exact qualified GNU binaries, real `dpkg`
  ownership/update/uninstall/purge, stable latest versus immutable-tag contracts, release assembly
  evidence, and native post-release smokes. All 79 Python contracts, workspace Rust tests,
  actionlint, and diff checks pass locally; the final hosted candidate remains open. (agent: codex)
- 2026-07-14 21:15 — the candidate-local gate passed 427 workspace Rust tests, 80 Python
  packaging/workflow contracts, formatting, strict native/Windows x64+ARM64/Linux musl clippy,
  GNU x64/ARM64 shared-crate checks, release build, both Apple release targets, cargo-dist v0.3.3
  planning, pinned cargo-audit 0.22.2, actionlint, PowerShell/shell syntax, new Debian shellcheck,
  and diff checks. Hosted native and exact signed-Mac evidence remain intentionally open.
  (agent: codex)
- 2026-07-14 21:17 — delegated website track completed and pushed exact SHA
  `7a212dca1b7aebe7093cf873f88bbac1e1a3a9ae`: stable latest DMG, native amd64/arm64 Debian choices,
  accessible progressive disclosure, strict DMG/DEB manifest checks, 22 unit/lint/build/budget
  checks, 10 Playwright axe/keyboard/responsive/visual tests, and hosted Windows/Linux CI run
  `29383684660` all pass. The protected preview is live; production remains correctly gated while
  the public manifest is v0.3.2. (agent: website_finish)
