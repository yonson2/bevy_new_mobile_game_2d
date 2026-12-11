# [029] Consolidation: M3, the release

**Status:** open
**Milestone:** M3
**Depends on:** [028]
**Created:** 2026-12-11
**Closed:** -

## Problem
Meta M3 ends: its work needs a pass of its own, the template a new version, and `main`
its first release without `meta/`.

## Approach
1. A consolidation pass over meta M3: the same terms everywhere, the docs against what
   was built.
2. `docs/template.md`: the version 2026.12.4, and a new section "Other changes in
   2026.12.4" after the 2026.12.3 one: `main` has no `meta/`, and [002] no longer
   deletes it.
3. The consolidation read (`python3 tools/issues.py --dir meta/issues --base develop
   fresh 29`), its fixes; close; `just check`; commit; merge `m3` into `develop`
   (`--no-ff`).
4. Before the close, `just check` passes in a worktree of the staged tree without
   `meta/`, as in [027]. On `develop`: `meta/release.sh`. Then push `develop`, `main`
   and the tag. The tag and CI are the release's record.
5. If the release's `just check` still fails, nothing moves. If CI fails after the
   push, the pushed tag stays. In both cases the fix is a new meta milestone from
   `develop`, and its consolidation releases the next version.

## Verification
`git ls-tree -d main meta` prints nothing; `git tag --points-at main` prints
`v2026.12.4`; `git ls-remote origin develop main v2026.12.4` shows the three; `gh repo
view --json defaultBranchRef` names `main`; CI passes on `main` and `develop`.

## Notes
- 2026-12-11: owner: `main` keeps its history and goes on from `v2026.12.3`.
- 2026-12-11: owner: no agent test run for this milestone: it is a meta change.
- 2026-12-11: owner: at the end, commit, release, tag and push.
- 2026-12-11: owner: `main` stays GitHub's default branch, so "Use this template" copies
  it; the `README.md` line is the only rule for contributors, with no branch rule.
