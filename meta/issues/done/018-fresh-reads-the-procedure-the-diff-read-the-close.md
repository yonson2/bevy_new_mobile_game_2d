# [018] Fresh reads: the procedure, the diff read, the close check

**Status:** done
**Milestone:** M2
**Depends on:** [017]
**Created:** 2026-12-11
**Closed:** 2026-12-11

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
- 2026-12-11: the scratch-clone checks of the design's Verification, 13 cases, pass in a
  clone with `main` and no remote, running the working copy's `tools/issues.py`: nothing
  staged fails; a wip commit and the staged rest are both in the diff; a wip with nothing
  staged warns; a `[NNN] wip:` line in a commit body is not a base; a `[009] wip:` commit
  on `main` is not searched; a Rules edit in `issues/README.md` is in the diff; the
  `owner:` filter keeps a wrapped owner entry and drops a wrapped agent entry; a
  Notes-only issue gets the whole file with its first line; `close` refuses without a
  record line, closes with one, and closes an owner-run issue without one; a
  consolidation gets `<NNN>.milestone.diff`; no `main` fails.
- 2026-12-11: fresh read diff: fresh, 9 findings. All fixed. The Blocker: the owner's
  `~/.gitconfig` sets `diff.external difft`, so `fresh` wrote difftastic's side-by-side
  output, not a patch, and `-D` did nothing. Every diff call now has `--no-ext-diff
  --no-color`. The Major: "the result is in Notes" reached the agent only; the file now
  says it on its first line. The Minors: a warning for files that are not staged; the
  re-read runs `just check`; hard rule 1 names the guard; "for example" before the list of
  invariants; "Where it sits" no longer claims steps that do not exist yet; the template
  line in the template itself is a meta issue; two wording fixes.
- 2026-12-11: fresh read diff re-read: fresh, 7 findings. All fixed, with no further read.
  The Major said the warning was not asked for and missed new files. It stays, because it
  settles the first read's finding, and it now also names new files that were never
  added. The Minors: a Notes-only issue includes an edit to the tracker's own rules, so
  the reader reads the Notes and the diff; "for a diff or consolidation read"; the check
  read's hand-off ends at "for context."; the deleted-file wording; two lines wrapped.
- 2026-12-11: the guard found no change after either read.
- 2026-12-11: the design's pseudocode and section 3 now name `--no-ext-diff`, the warning
  and the first line of a Notes-only file.
