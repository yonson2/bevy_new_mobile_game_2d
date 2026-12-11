# [029] Consolidation: M3, the release

**Status:** done
**Milestone:** M3
**Depends on:** [028]
**Created:** 2026-12-11
**Closed:** 2026-12-11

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
   `meta/`, as in [027]. On `develop`: `meta/release.sh`. Then the agent pushes
   `develop`, `main` and the tag: the owner decided it for this release (Notes); hard
   rule 2 and the meta rule stay for later milestones. The tag and CI are the
   release's record.
5. If the release's `just check` still fails, nothing moves and no tag exists: the fix
   is a new meta milestone from `develop`, and it releases 2026.12.4. If CI fails after
   the push, the pushed tag stays: the fix is a new meta milestone, and it releases
   2026.12.5.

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
- 2026-12-11: the pass over meta M3: "release", `develop` and `meta/release.sh` mean the
  same in `README.md`, `docs/template.md` and `meta/issues/README.md`; the meta rule
  names each shipped line it replaces; `git diff main..HEAD` outside `meta/` is 8
  files. `meta/designs/fresh-read.md` line 302 still says no shipped doc names `meta/`:
  it is M2's design record, so it stays.
- 2026-12-11: version 2026.12.4; "Other changes in 2026.12.4" after the 2026.12.3
  section. `just check` passes, and in a worktree of the staged tree without `meta/`.
- 2026-12-11: fresh read consolidation: fresh, 4 findings
- 2026-12-11: fixed Major "step 4 does not say who pushes": the agent pushes this once,
  by the owner's decision in Notes; hard rule 2 and the meta rule stay.
- 2026-12-11: fixed Minor "a pull request merged into `develop` never ships if the next
  milestone changes only `meta/`": the release test is `git diff --quiet main HEAD --
  . ':!meta'` in the consolidation, in `docs/template.md` and `meta/issues/README.md`.
- 2026-12-11: fixed Minor "`README.md` calls `meta/` the work log": "the template's own
  files".
- 2026-12-11: fixed Minor "the version after a failed release": named for each case.
