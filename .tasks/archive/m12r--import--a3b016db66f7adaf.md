# Task #m12r

Imported from Completed

- [x] **M11/M12 hot-apply review fixes and M12R polish** - reviewer pass found the reload path collapsed backend-capability vs user-preference; the four contract bugs landed on `main` (`c8b63e1`, pushed 2026-06-28), and the remaining config/TUI polish is now complete (done 2026-06-28). See `m12r.md` #m12r
  - [x] **MAJOR — FIXED** Re-enabling mouse-steal via reload was a silent no-op: `cursor_warp_supported` was seeded from the `no_mouse_steal` preference and never reset true. Now a pure platform capability (`initial_cursor_warp_supported()` → `true` on Windows), degrading only on a real warp failure; the preference rides `MouseStealOptions::enabled`. Verified end-to-end (start steal-off → `do nab` UNSUPPORTED; flip config + reload → `do nab` accepted). ADR 0006.
  - [x] **MAJOR — FIXED** Collect-window backend-failure was resurrected on reload. `BackendState` gained `collect_window_supported`, threaded through `effective_options`, latched false in the collect-failure branch, so the loss is durable across reloads. Engine/config test `backend_collect_loss_disables_collect_window`. ADR 0006.
  - [x] **MINOR — FIXED** Poke `Busy`/`Unsupported` outcomes were dropped (IPC answered `Ok` at enqueue). `honk-control` now does a bounded request/response round-trip (`ControlRequest` + 2 s wait + `PokeOutcome`→`ControlResponse`); `reload` reports `RELOAD_REJECTED` on failure. CLI/TUI "rejected: {code}" now fires. ADR 0005.
  - [x] **EXTRA — FIXED** (found in this pass) Disabling `interaction.pat_streak` also disabled the click reaction; decoupled so clicking still triggers hyper/nab with pats off. Engine test `clicking_the_goose_triggers_hyper_even_with_pat_streak_off`. ADR 0006.
  - [x] Added ADR 0005 + ADR 0006 (closing the missing-ADR process gap) and updated `CHANGELOG.md` + `HUMAN_CHANGELOG.md` in lockstep.
  - [x] Corrected by construction: capability states now genuinely stay distinguishable after reload, so the M12 Done readiness note holds.
  - [x] **MINOR — FIXED** `[speeds]`/`[mud]`/`[colors]` now validate, map into `WorldOptions`, hot-apply to movement/footmark/render behavior, and surface in the TUI.
  - [x] **MINOR — FIXED** Unknown TOML keys now warn once while preserving unknowns on save; quiet start/end rows edit in 15-minute increments.
  - [x] **MINOR — FIXED** TUI `Start` now launches `start --config <path>` with null stdio and Windows detached process flags.
  - [x] **NIT — FIXED** TUI now uses a current-thread Tokio `select!` loop, reducer-owned command results, row-model counts, scroll support, and two-step dirty quit confirmation.
