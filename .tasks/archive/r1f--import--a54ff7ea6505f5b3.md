# Task #r1f

Imported from Completed

- [x] **R1 — reliability + correctness fixes (all platforms)** - the ranked defect list from the 2026-07-07 Fable evaluation; gates R2's visual verification (DPI first). Plan: `~/.claude/plans/examine-this-goose-program-enchanted-charm.md` (done 2026-07-08; commits 90ad936 + b65424f) #r1f
  - [x] Windows PMv2 DPI awareness + `WM_DPICHANGED`/`WM_DISPLAYCHANGE` monitor rebuild.
  - [x] Non-blocking collect-window state machine + Notepad child kill on close/stop (fixes sim freeze, IPC TIMEOUT, zombie leak).
    > Typing is now best-effort (focus steal skips a note instead of latching collect off) — deliberate, in ADR 0015.
  - [x] Unix singleton flock liveness (replaces stale `create_new` lockfile).
    > rustix flock, kernel-released on crash; lock file intentionally never unlinked.
  - [x] macOS NSApp event-drain pump + rep-owned bitmap present (no external Vec aliasing).
  - [x] Linux degraded-overlay honesty: loud failure unless `HONK300_ALLOW_HEADLESS=1`; `overlay` capability in status protocol.
    > + X11 XFixes region caching, event mask set once. CI smoke uses real Xvfb/sway — env var NOT added there.
  - [x] Wire `behavior.attack_randomly` into the roam deck (default off, capability-gated; TUI toggle; commit b65424f).
  - [x] TUI rows for `mouse.grab_distance`/`drop_distance` (landed with R2 TUI work on r2-renderer).
  - [x] Non-purge `uninstall` relocates user memes/notes to `preserved-<ts>` with printed location.
  - [x] ADR 0015 written; CHANGELOG + HUMAN_CHANGELOG lockstep entries staged on r1-reliability.
  - [x] Local gate green on integrated branch (223 tests) + cross-target checks; Windows live smoke on r2 passed.
  - [x] Committed `90ad936` on r1-reliability with Emmett's go-ahead (2026-07-08); merging into r2 then main.
