# [026] Intake: M3 Release branch

**Status:** done
**Milestone:** M3
**Depends on:** [024]
**Created:** 2026-12-11
**Closed:** 2026-12-11

## Problem
A game made from the template gets `meta/`: 25 issues of the template's own work, a
design of 1300 lines and a second tracker. They stay until the game's [002] deletes them,
an agent can read them during the [001] interview, and every game repeats the same
delete step.

## Approach
1. Branch `develop` from `main` at `v2026.12.3`, and `m3` from `develop`.
2. The M3 goal in `meta/issues/README.md`; the issues that reach it: [027], [028],
   [029]; the map of each goal clause to its issues.
3. The intake read (`docs/fresh-read.md`, the intake point), its fixes, the owner's
   answers as `owner:` lines.

## Verification
`git branch --list develop m3` shows both; `python3 tools/issues.py --dir meta/issues
check` passes; Notes have the map and a `fresh read intake` line.

## Notes
- 2026-12-11: owner: the template's work moves to a branch named `develop`; `main` holds
  only releases, without `meta/`.
- 2026-12-11: owner: the README tells contributors to work on `develop`.
- 2026-12-11: owner: `main` keeps its history and goes on from `v2026.12.3`.
- 2026-12-11: owner: no agent test run for this milestone: it is a meta change.
- 2026-12-11: owner: at the end, commit, release, tag and push.
- 2026-12-11: the map. "the template's work happens on `develop`" -> [028] (the meta
  rules, CI on `develop`, `--base develop` for the meta tracker's reads, the README
  line). "`main` holds only releases, without `meta/`" -> [028] (`meta/release.sh`)
  and [029] (the first release). "a game gets only what makes a game" -> [027] (no file
  outside `meta/` needs `meta/`; [002] loses its delete step).
- 2026-12-11: owner: `main` stays GitHub's default branch, so "Use this template" copies
  it; the `README.md` line is the only rule for contributors, with no branch rule.
- 2026-12-11: fresh read intake: fresh, 10 findings. More than 10: 2 more; not checked:
  how GitHub's "Use this template" behaves today
- 2026-12-11: fixed Major "[027]'s check with `meta/` moved away contradicts its step
  1": the loop stays guarded by `-f` and takes `issues */issues`; the check runs on a
  tree without `meta/`; the `git grep` check names only `docs/template.md`.
- 2026-12-11: fixed Major "[028]'s scratch-clone test cannot run as written": its
  Verification gives the setup, a test version and the order.
- 2026-12-11: fixed Major "[028] and [029] lack the owner lines that bind them": copied.
- 2026-12-11: fixed Major "the default branch and a merge into `main`" (an owner
  question, answered: see the owner line above): [029] checks `defaultBranchRef`, and
  `meta/release.sh` stops when `main` is not at a tag.
- 2026-12-11: fixed Minor "[027] and [028] both rewrite 'Keeping the template
  current'": [028] alone does.
- 2026-12-11: fixed Minor "two stale lines": [027] steps 3 and 4 name them.
- 2026-12-11: rejected Minor "template-only lines ship to a game" (`--base`, the `develop`
  trigger): `--base` is a tracker option a game can use too, and the trigger runs nothing
  in a repo with no `develop`; a second edit of the release tree could go stale.
- 2026-12-11: fixed Minor "a meta-only milestone and the release": [028] step 5 keeps
  the condition; a milestone that changes only `meta/` makes no release.
- 2026-12-11: fixed Minor "how the worktree shares `target/`": a `target` symlink.
- 2026-12-11: fixed Minor "[029] closes before the release": step 4 says where a
  failure goes.
- 2026-12-11: fixed Minor "CI on `develop` saves no cache": [028] step 3.
- 2026-12-11: fixed Minor "'Other changes in 2026.12.4' does not exist": a new section.
- 2026-12-11: fresh read intake re-read: fresh, 9 findings
- 2026-12-11: fixed Major "the `--base` check shows nothing": [028] checks a test
  `Consolidation:` issue's `milestone.diff` with and without `--base`, after the test
  release moved `main`.
- 2026-12-11: fixed Minor "the third run stops on the tag, and one guard is never
  tested": the third run has a raised version; the guard "`main` already has those
  files" goes, because the other two cover every case.
- 2026-12-11: fixed Minor "two release conditions leave a gap": one test, a file
  outside `meta/`.
- 2026-12-11: fixed Minor "a worktree of a commit that does not exist yet": [027] and
  [028] name the method on the staged tree.
- 2026-12-11: fixed Minor "a failed release names no milestone": [029] runs the check
  without `meta/` before the close; a later failure goes to a new meta milestone and
  the next version.
- 2026-12-11: fixed Minor "hard rule 2 and the consolidation clause say `main`":
  [028] step 5 says the meta rule replaces them for meta work, and the owner pushes.
- 2026-12-11: fixed Minor "the owner lines differ from the source": the copies have
  [026]'s text. These are the owner's decisions, not answers to owner questions, so
  they keep the format of `AGENTS.md`, "Working with the owner".
- 2026-12-11: rejected Minor "split [028]": its step 5 writes one rule for both halves,
  and its test runs the release and then `--base` in one clone; the diff is in the size
  of [023].
- 2026-12-11: fixed Minor "'Include all branches' copies `develop`": `gh repo create`
  has `--include-all-branches`; [028] step 4 says to leave it off.
