# Task #g17

Imported from Completed

- [x] **Qualify cross-platform reinstalls and publish the Mac command follow-up** (owner codex) (done 2026-11-25) #g17
  - [x] Correct and regression-test macOS, Windows and Linux installer behavior.
  - [x] Test returning website users, CLI installs and package ownership transitions.
  - [x] Qualify exact candidate and merged source across the release matrix.
  - [x] Publish v1.11.4 and independently verify all public assets.
  - [x] Qualify the v1.11.5 Mac command fix, public installs and live website downloads.

# Qualify cross-platform reinstalls and publish the Mac command follow-up

## Status
Done. The public installers and production download guide passed. See [v1.11.5 readiness](../../docs/readiness/v1.11.5-readiness.md).

## Verification
- [x] Install from v1.11.3, reinstall the same candidate, and exercise the managed CLI.
- [x] Preserve settings, personal media, startup choices, ownership and rollback.
- [x] Pass local, native candidate, main, publication, public asset and website checks.

## Activity
- 2026-11-24. Independently verified the reported Mac check and public architectures. Reproduced Linux selector and desktop argument behavior and the Windows 32-bit path discrepancy.
- 2026-11-24. Implemented and locally qualified installer changes. Initial hosted run exposed a stale Debian expectation and a glibc mismatch in the x64 compositor probe build host.
- 2026-11-24. Source 92d426e passed all applicable PR checks and signed Xcode 27 qualification. Its portable Windows ARM64 producer encountered missing Microsoft SDK catalog headers. The build plan now selects supported native ARM64 hosts on Windows and Mac.
- 2026-11-24. Qualified the actual PackageKit local-file handoff and GIO settings launch on Ubuntu. Added transaction identity coverage for active, queued and simulated package requests.
- 2026-11-24. PR 28 merged the exact source after all 56 candidate jobs passed. All 45 required merged-source checks passed before the annotated tag was pushed.
- 2026-11-24. All 47 public assets verified. Fresh Mac tests identified an alias ownership defect on both published versions. Fix forward in v1.11.5 and test all aliases before publication.
- 2026-11-25. All 33 applicable source checks and 56 candidate checks passed for the command fix. PR 29 merged the exact tested commit.
- 2026-11-25. Published v1.11.5 after 45 merged-source and 56 production checks. Verified all 47 public files, 13 public installer jobs, and a real PackageKit transition from v1.11.4.
- 2026-11-25. Qualified the deployed download page across seven system and processor choices and checked manual operating-system changes. Updated the README with matching install instructions and the one-time older Mac repair.
