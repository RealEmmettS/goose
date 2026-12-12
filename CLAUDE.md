# CLAUDE.md

Read `AGENTS.md` in this directory for the current project instructions, locked contracts,
source-of-truth pointers, task-board workflow, checks, and changelog rules. It is the shared
instruction source for this repository.

The detailed pre-refinement instruction text and release chronology are preserved in
`docs/history/CLAUDE-before-refinement.md`. They are historical evidence; current decisions
are in `AGENTS.md` and the accepted numbered records under `docs/adr/`.

See ADR 0061 for the unreleased Home, app launch, motion and macOS scheduling changes. Use the same backed-up reset for `goose reset`, `setup --reset` and General. The release needs operator review before tagging.

## Task management system

Work from .tasks/TASKS.md, .tasks/MILESTONES.md and .tasks/CLAUDE.md. Read the active task in .tasks/tasks/<id>.md. Humans and agents share the board, review queue, comments, results and success criteria. Run `node .tasks/board-server.mjs agent help` for revision-checked edits. Setup and operating guide: https://github.com/RealEmmettS/shaughv-tasks/blob/main/AGENT-QUICKSTART.md
