# CLAUDE.md

Read `AGENTS.md` in this directory for the current project instructions, locked contracts,
source-of-truth pointers, task-board workflow, checks, and changelog rules. It is the shared
instruction source for this repository.

The detailed pre-refinement instruction text and release chronology are preserved in
`docs/history/CLAUDE-before-refinement.md`. They are historical evidence; current decisions
are in `AGENTS.md` and the accepted numbered records under `docs/adr/`.

See ADR 0061 for Home, app launch, motion and macOS scheduling. ADR 0062 covers the green launcher and separate menu artwork. Use the same backed-up reset for `goose reset`, `setup --reset` and General. See `docs/readiness/v1.12.0-readiness.md` for the operator review, release results and remaining performance work.

## Task management system

Work from .tasks/TASKS.md, .tasks/MILESTONES.md and .tasks/CLAUDE.md. Read the active task in .tasks/tasks/<id>.md. Humans and agents share the board, review queue, comments, results and success criteria. Run `node .tasks/board-server.mjs agent help` for revision-checked edits. Setup and operating guide: https://github.com/RealEmmettS/shaughv-tasks/blob/main/AGENT-QUICKSTART.md
