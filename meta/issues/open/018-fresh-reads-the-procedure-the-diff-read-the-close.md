# [018] Fresh reads: the procedure, the diff read, the close check

**Status:** open
**Milestone:** M2
**Depends on:** [017]
**Created:** 2026-12-11
**Closed:** -

## Problem
The agent's work has only two readers: `just check` and the owner at the stops. No one
reads a diff the way a new person would, so the agent's own gaps reach the commit.

## Approach
The design, `meta/designs/fresh-read.md`, "Meta [018]", and Technical Plan sections 1 to 8:
- `tools/issues.py`: `fresh N` writes `target/fresh-read/<NNN>.diff`, `<NNN>.issue.md`
  (without the agent's own Notes) and, for a `Consolidation:` issue,
  `<NNN>.milestone.diff`. `close N` refuses an issue that is not owner-run and has no
  `fresh read` line in Notes.
- `docs/fresh-read.md` (the procedure, the diff row) and `docs/fresh-read/diff.md`.
- `AGENTS.md`: the guard line, hard rules 1 and 8, the `owner:` line, two rows.
- `issues/README.md`, `ARCHITECTURE.md` (glossary, section 7), `docs/dev-harness.md`, the
  `justfile` comment, a `meta/issues/README.md` line.

## Verification
The scratch-clone checks of the design's "Meta [018]" Verification pass; this issue's
Notes have a `fresh read diff` line and `close 18` passes; `wc -l AGENTS.md` is at most
120; `just check` passes.

## Notes
-
