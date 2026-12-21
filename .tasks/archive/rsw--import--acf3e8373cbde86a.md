# Task #rsw

Imported from Completed

- [x] **Sway desktop observations** - explicit native window/fullscreen support with exact-version evidence and honest action limitations (needs #rkde) (ms #refine) (owner codex) (done 2026-09-08) #rsw
  - [x] Prove the authenticated native socket, window identity and actual bounded placement premise.
  - [x] Resolve the active-drag boundary: keep movement unsupported under ADR 0046.
  - [x] Qualify the production read-only Rust transport and untrusted-peer refusal.
  - [x] Integrate explicit Rust and native settings setup/removal with disconnect handling and unsupported action checks.
  - [x] Qualify native architectures, the complete candidate and fresh public distribution before website claims.

TT;DR: Ship separately qualified, explicitly enabled Sway window/fullscreen observations.

## Why
The approved refinement requires compositor-specific follow-on integrations after KDE.

## Scope
Native window observations and fullscreen awareness through Sway's own IPC, with explicit
setup/removal and independent capability reporting. ADR 0046 keeps production movement
unsupported because standard Sway IPC supplies no authoritative active-drag state. Pointer
control also requires a separately demonstrated permission and observation path. Preserve current
configuration, foreign desktop settings, terminal protection, graceful shutdown and installer
ownership. KDE evidence does not qualify Sway.

## Plan
First prove socket peer ownership, real native window identity and actual bounded placement
in a disposable Sway desktop on each native Linux architecture. Inspect the first failed
premise after at most two native attempts before expanding runtime or GUI wiring. Then
exercise stale identities, user drags, missing outputs, revocation and restart through Rust.
The existing parent #rwl tracks completion of all compositor adapters; #rkde gates publication.

## Acceptance
The real goose uses only proven Sway observations after explicit setup, reports unsupported
actions accurately and withdraws observations on lost authority. Native owned props retain
normal compositor placement. A new immutable public release and
its website guidance follow all project-required candidate/main and public-byte gates.

## Evidence
Authoritative protocol: https://github.com/swaywm/sway/blob/master/sway/sway-ipc.7.scd
It specifies the native socket framing, tree identities, application PIDs, visible geometry
and command responses.

Native run https://github.com/RealEmmettS/goose/actions/runs/34212710026 passes on
Sway 1.9 (Ubuntu 24.04) and 1.10.1 (Debian trixie), each on x64 and ARM64. Actual
socket peer credentials match the privately launched compositor and Unix user. Native
fixture windows expose their real PID, application identity and floating geometry;
the exact owned target moves six pixels while the protected fixture stays unchanged.
Fullscreen enters/exits and the closed fixture disappears from the live tree.

The native tree/seat results and upstream IPC documentation expose no authoritative
active user-drag state. Window movement is therefore only a native operation premise;
it does not yet qualify animated deliveries. Resolve that safety boundary explicitly
before production movement. Pointer authority remains separately unsupported.

## Verification
- [x] Actual supported Sway versions on x64/ARM64 pass native movement and refusal scenarios.
- [x] Rust controls and native settings preserve drafts, ownership and revocation behavior.
- [x] Required source, architecture, package, immutable-publication and website checks pass.

## Status
Done. Immutable v1.7.0, unchanged-source qualification, all eight fresh-public
installation lanes and the independent 47-asset audit pass. Website PR 10 is
deployed and verified with all 22 downloads and matching manifest payload hashes.
See docs/readiness/v1.7.0-readiness.md for the exact source and publication evidence.

## Activity
- 2026-09-08 — Close the Sway handoff after website PR 10, production deployment 6330307374, cross-platform website checks and actual served guidance/download/manifest verification. Preserve the user-restored r6 website artwork and keep later adapters unadvertised.
- 2026-09-08 — Candidate 34226647760, unchanged main CI/settings/KDE/Sway and immutable publication 34235320328 pass. Preserve the original failed Windows fixture evidence and the successful exact-source retry. Independently verify 47 public assets and dispatch all eight fresh-public install lanes in 34239956864 before the website handoff.
- 2026-09-08 — The reviewed source passes Linux decoder/contention tests on all four native lanes. Actual XWayland maps the intentionally untitled client with a null name but recovers its real PID through XRes, so the fixture's null-PID expectation was false. Require that exact real PID and native null title; retain the separate nullable-PID decoder regression without claiming it was reproduced by this desktop.
- 2026-09-08 — Reproduce both reviewed decoder failures with production tests, then accept null titles and retain unknown-PID fullscreen windows. Replace observation try-lock failure with the short publication lock and add a contention regression. Extend the real native desktop fixture with a minimal untitled XWayland client omitting its PID; keep all authority and bounds checks.
- 2026-09-08 — Hold the candidate after the Windows host capture fails its old 80% empty-area assumption. Inspect the complete native image and all twelve reports; only that assumption fails after entry. Require every DWM pixel to match the exact presented surface over both controlled backgrounds, retain clipping/color/anatomy checks, and cover bounded poses and injected damage before rerunning native qualification.
- 2026-09-08 — Inspect all four complete native runtime results: real fullscreen manners,
  config changes, drafts, exact worker removal, consent revocation, socket replacement,
  deliberate reconnection, graceful/crash recovery and unrelated state preservation pass.
  Make the separate workflow mandatory for candidate/public builds. Preserve a healthy
  observer through repeated setup and add native CLI/GUI worker-identity verification.
- 2026-09-08 — The first integrated native run reaches a live goose and settings window
  but the new fixture omitted the accessibility service's enable step. Match the existing
  native accessibility workflow before retrying. Production decoder regressions also expose
  missing split-container fullscreen inheritance and no-output rejection; correct both and
  require their actual native states, plus bounded fragmented socket exchange tests.
- 2026-09-08 — Verify all four production Rust transport lanes, then connect explicit
  Sway consent to its independent bounded worker and native settings controls. Add actual
  engine fullscreen/configuration, native draft, revocation, socket replacement and
  retained-worker/restart qualification before making a public support claim.
- 2026-09-08 — Record ADR 0046 and implement a read-only Rust boundary restricted to
  qualified versions, private socket peer identity, stable ownership and bounded I/O.
  Extend the native fixture to exercise that exact decoder/transport and reject a
  same-user non-compositor listener before it receives any request.
- 2026-09-08 — Record all four native premise results, including the unresolved user-drag
  observation boundary. Do not promote raw movement support into a production capability.
- 2026-09-08 — Begin the isolated native socket/window premise with fixed reply bounds,
  native peer credentials and no modification of the user's compositor configuration.
- 2026-09-08 — Split the approved follow-on scope into a separately verifiable adapter task.
