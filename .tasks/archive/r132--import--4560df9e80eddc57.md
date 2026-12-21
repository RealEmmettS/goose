# Task #r132

Imported from Completed

- [x] **Publish v1.3.2 app-terminal bootstrap repair** - published and installed the immutable architecture-detection patch, passed public/site/updater proof, and transferred the Codex job-containment gap exposed by the final runtime check to #r133 (done 2026-07-19) (owner codex) #r132
  - [x] Reproduce the v1.3.1 public bootstrap failure from the Codex app terminal without mutating the v1.2.6 install.
  - [x] Add machine/runtime architecture fallbacks and a scrubbed-environment execution regression.
  - [x] Pass the complete local and committed-tree v1.3.2 qualification gate.
  - [x] Pass exact-SHA candidate and unchanged-main CI without creating a tag early.
  - [x] Publish immutable v1.3.2 and pass all eight fresh-public-byte plus production-site checks.
  - [x] Install official v1.3.2 from the Codex terminal and verify ownership, aliases, updater JSON, and launcher identity.
  - [x] Record the terminal-job retention gap and transfer its immutable fix-forward plus grouped branch cleanup to #r133.

TT;DR: Publish a narrow immutable v1.3.2 so the documented Windows bootstrap works inside the Codex app terminal, then install the official bytes on the Alienware and complete the updater/app-runtime proof originally targeted at v1.3.1.

## Why

v1.3.1 is a valid immutable release and its candidate, same-SHA main, atomic publication, all-eight
fresh-public-byte, and production-site gates passed. The first physical install attempt then failed
before download or UAC because the Codex app terminal intentionally omits both inherited processor
architecture variables. Windows still exposes the authoritative machine architecture, but the
bootstrap did not consult it. The v1.2.6 installation remained byte-for-byte unchanged.

## Plan

Resolve architecture from the existing WOW/process signals first, then the Windows machine-scoped
signal, then .NET's OS architecture. Keep x64/ARM64 artifact choice, exact-tag size/SHA-256 pinning,
Global-MSI ownership, UAC, immutable slots, and the v1.3.0 detached app runtime unchanged. Freeze one
candidate SHA, repeat the complete release matrix, verify public/site bytes, and run the unmodified
versionless command from the same scrubbed Codex terminal before updater and lifecycle qualification.

## Impact

The public Windows command no longer depends on optional environment inherited from its hosting app.
Risks are selecting the wrong architecture or weakening bootstrap verification; the ordered native
signals and unchanged exact-artifact pinning keep those boundaries explicit. v1.3.1 stays immutable.

## Acceptance

One exact v1.3.2 commit passes local, candidate, same-SHA main, atomic publication, and all eight
fresh-public-byte gates. The production page advances to the exact release. From the Codex terminal
with processor variables absent, the documented public command installs v1.3.2 and the Alienware
proves receipt/registration/PATH/public-byte/launcher identity, clean one-object updater JSON, one
detached hidden runtime across duplicate starts, graceful stop, and no staging or duplicate residue.

## Status

Done. Immutable v1.3.2 was published, publicly verified, and installed from the scrubbed Codex
terminal. The updater/receipt/launcher proof passed. Its final start check exposed that a Windows
new process group does not leave Codex's containing job; `#r133` owns the immutable fix-forward.

## Activity

- 2026-07-19 — v1.3.1 published from exact commit
  `682e674e0e2481a18cc2f39fa474962163d5ad74`: candidate `29707311920`, same-SHA main
  `29707620354`, atomic publication `29707897998` attempt 2, and eight-lane public run
  `29708391434` passed. The release has 47 assets and a 22-payload manifest; exact/latest public
  manifest and bootstrap bytes agree. Production desktop and 390x844 mobile UI, all three OS
  commands, release links, zero horizontal overflow, and a clean browser console passed.
  (agent: codex)
- 2026-07-19 — the exact public versionless PowerShell command failed before UAC with
  `Unsupported Windows architecture:` because both process variables are absent in the Codex app
  terminal. Machine scope reports `AMD64` and .NET reports `X64`. The protected v1.2.6 receipt kept
  SHA-256 `8142140243AB38F1A590DB138F589A9CF94A0E591021737F0570CE36E205F9F1` and timestamp
  `2026-07-19T06:20:39.7232925Z`; the installed version stayed 1.2.6. (agent: codex)
- 2026-07-19 — added the ordered machine/runtime fallbacks and executed the generated template
  prefix with both process variables removed; it selected `x86_64-pc-windows-msvc`. The focused
  execution and PowerShell parser regressions pass. (agent: codex)
- 2026-07-19 — complete working-tree qualification passed: formatting, strict native plus both musl
  Clippy targets, 445 Rust tests, optimized x64 PE/subsystem checks, ARM64 Windows release compile,
  123 Python contracts with three platform skips, every PowerShell parser, actionlint, RustSec over
  418 dependencies, an eight-target v1.3.2 cargo-dist plan, and the 108-file package shape. The
  bounded 79.8-second physical lifecycle passed without desktop obscuration using binary SHA-256
  `631E80243A9930B8DA1D6CF41B54E829324EF1D6EE48767628BE1D09974A38B1`; no Honk300 process
  remained. (agent: codex)
- 2026-07-19 — clean committed source `7c068ac419c44b66e453e18027acaf0020d7487e` passed the
  108-file package-list gate with the repaired bootstrap template, its execution regression, both
  Windows entrypoints, v1.3.2 metadata, and no uncommitted state. (agent: codex)
- 2026-07-19 — exact final commit `656b9295f095df486255f80854a63a77a5f31e6c` passed candidate
  `29708871482` and same-SHA main CI `29709167422`. Publication `29709410451` succeeded on attempt
  3 after two official GitHub Actions/API outage failures, and fresh-public-byte run `29711678501`
  passed all eight lanes. The release has 47 assets and 22 manifest payloads; latest/exact bytes
  and production desktop/mobile commands passed. (agent: codex)
- 2026-07-19 — the exact public PowerShell command installed v1.3.2 machine-wide from the same
  scrubbed Codex terminal. The protected PowerShell/Global receipt, public MSI size/hash, all three
  identical aliases, independently hashed launcher, and one HKLM registration agree. Installed
  `goose update --json` exited zero with exactly one `up_to_date` stdout object and did not change
  either receipt. (agent: codex)
- 2026-07-19 — the final public-start check showed that Codex's command runner retains descendants
  in a breakaway-permitted Windows job. The CLI/app readiness chain works, but the tool cell tracks
  the long-lived runtime because `CREATE_NEW_PROCESS_GROUP` is not job detachment. Raw presenter
  and CAPTUREBLT captures proved the reported black clipboard rectangles were capture artifacts:
  v1.2.6 direct, v1.3.2 direct, v1.3.2 app, and every graceful-stop frame remained transparent.
  Immutable v1.3.2 remains published; `#r133` carries the job-breakaway fix. (agent: codex)
