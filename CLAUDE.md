# CLAUDE.md

Read `AGENTS.md` in this directory for the current project instructions, locked contracts,
source-of-truth pointers, task-board workflow, checks, and changelog rules. It is the shared
instruction source for this repository.

The detailed pre-refinement instruction text and release chronology are preserved in
`docs/history/CLAUDE-before-refinement.md`. They are historical evidence; current decisions
are in `AGENTS.md` and the accepted numbered records under `docs/adr/`.

See ADR 0061 for Home, app launch, motion and macOS scheduling. ADR 0062 covers the green launcher and separate menu artwork. Use the same backed-up reset for `goose reset`, `setup --reset` and General. See `docs/readiness/v1.12.0-readiness.md` for the operator review, release results and remaining performance work.

## Task management system

Run `node .tasks/setup.mjs` to update and open the board. Use `node .tasks/board-server.mjs agent brief` (or `brief ID`) for shared tasks across worktrees. Track edits on a task. After verifying, use finish ID --by NAME --text RESULT. Save decisions for Review. Use checkin for larger jobs. See `agent help` for commands. Setup and operating guide: https://github.com/RealEmmettS/shaughv-tasks/blob/main/AGENT-QUICKSTART.md
