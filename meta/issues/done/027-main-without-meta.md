# [027] Main without meta

**Status:** done
**Milestone:** M3
**Depends on:** [026]
**Created:** 2026-12-11
**Closed:** 2026-12-11

## Problem
Four files outside `meta/` name it, and a release without `meta/` must pass `just check`
and read clean to a game owner.

## Approach
1. `tools/check-repo.sh`: the loop takes `issues */issues` and keeps its `-f` guard, so
   no path in it names `meta/`.
2. `tools/check-docs.py`: `meta` leaves the path pattern, so a doc can name `develop`'s
   `meta/` and still pass on `main`.
3. `tracker/README.md`: the `ISSUES_DIR` line names no meta tracker;
   `meta/issues/README.md` gets the board command for its tracker, and its first
   sentence no longer says a game deletes `meta/`.
4. `issues/open/002-make-the-template-yours.md`: the step that deletes `meta/` and its
   Verification clause go; the steps renumber; its Problem no longer names the
   template's work log.

## Verification
`git grep -n "meta/" -- . ':!meta'` finds only lines of `docs/template.md`, "Keeping
the template current"; in a worktree of the staged tree without `meta/` (`git
write-tree` and `git commit-tree` from an index without `meta/`, as [028]'s `meta/release.sh`
will), `tools/check-repo.sh` passes; `just check` passes.

## Notes
- 2026-12-11: `git grep -n "meta/" -- . ':!meta'` finds only `docs/template.md` lines 16
  and 17; in a worktree of the staged tree without `meta/`, `tools/check-repo.sh` passes
  (16 open issues, 9 ledger files, 19 docs); `just check` passes.
- 2026-12-11: fresh read diff: fresh, 3 findings
- 2026-12-11: fixed Minor "[002]'s 'history must start clean' was the reason to delete
  `meta/`": the clause goes.
- 2026-12-11: fixed Minor "`meta/issues/README.md` says `main` has no `meta/` before the
  release": "From 2026.12.4".
- 2026-12-11: fixed Minor "the Verification names a script that does not exist yet":
  "as [028]'s `meta/release.sh` will".
