# [028] The release script and the develop branch

**Status:** done
**Milestone:** M3
**Depends on:** [027]
**Created:** 2026-12-11
**Closed:** 2026-12-11

## Problem
Nothing builds a release, CI runs only for `main`, contributors do not know where to
work, and the meta tracker's reads measure from `main`, which after the first release is
no longer where a meta milestone branch starts.

## Approach
1. `meta/release.sh`: on `develop` with a clean tree, it takes the version from
   `docs/template.md`, builds a tree of `develop`'s files without `meta/`, commits it on
   `main` with the last release as its one parent, runs `just check` on that commit in a
   worktree whose `target` is a symlink to the repo's `target/` (`tools/replay.sh` uses
   relative paths), then moves `main` and tags it. It pushes nothing. It stops, with
   the reason, if the tag exists or if `main` is not at a tag (a commit on `main` that
   is no release).
2. `tools/issues.py`: `--base BRANCH` (default `main`), the branch that `fresh` measures
   from (`BASE..HEAD`, `git merge-base BASE HEAD`).
3. `.github/workflows/ci.yml`: push and pull requests on `develop` too; the Rust cache
   saves on `develop` too.
4. `README.md`: contribute on `develop`; `main` holds the releases; "Use this template"
   with "Include all branches" off.
5. `meta/issues/README.md`: for meta work this replaces hard rule 2's merge into `main`
   and the consolidation clause of `issues/README.md`: a meta milestone's branch starts
   from `develop` and merges into it; its `fresh` commands take `--base develop`; a meta
   milestone that changes a file outside `meta/` raises the version once, in its
   consolidation, and ends with `meta/release.sh`; one that changes only `meta/` does
   neither; the owner pushes `develop`, `main` and the tag. `docs/template.md`, "Keeping
   the template current": the work happens on `develop`, with its log in `meta/issues/`
   there; `main` gets each release from `meta/release.sh`, which tags it; the owner
   pushes; the version rule uses the same test.

## Verification
`bash -n meta/release.sh` passes. In a scratch clone: `main` from `origin/main`;
`develop` from `origin/m3` with this issue's staged diff applied and committed, and a
test version in `docs/template.md`. Then:
- `meta/release.sh` passes; `git rev-parse main^` is the old `main`; `git ls-tree -d main
  meta` prints nothing; `git tag --points-at main` prints the test tag.
- A second run stops on the tag. With a raised test version and a commit on `main`, it
  stops on "no release".
- On a branch from `develop` with an active test `Consolidation:` issue,
  `tools/issues.py --dir meta/issues --base develop fresh N` writes a `milestone.diff`
  with the branch's change only; without `--base` it also holds `develop`'s commits.

`grep -n develop README.md .github/workflows/ci.yml` finds the lines; `just check`
passes.

## Notes
- 2026-12-11: owner: the README tells contributors to work on `develop`.
- 2026-12-11: owner: `main` keeps its history and goes on from `v2026.12.3`.
- 2026-12-11: owner: `main` stays GitHub's default branch, so "Use this template" copies
  it; the `README.md` line is the only rule for contributors, with no branch rule.
- 2026-12-11: `bash -n meta/release.sh` passes. In a scratch clone (`main` from
  `origin/main`, `develop` from `origin/m3` with the staged diff, version 2026.12.90):
  `meta/release.sh` passed its `just check`; `main` became `ac1de1e`, "Release
  2026.12.90", whose one parent is `3a7b418`; `git ls-tree -d main meta` printed
  nothing; the tag was on `main`; the worktree was gone. A second run stopped on "the
  tag exists"; with version 2026.12.91 and a commit on `main`, it stopped on "no
  release". With an active test `Consolidation:` issue on a branch from `develop`, the
  `milestone.diff` held 2 files with `--base develop` and 15 without it.
  `grep -n develop README.md .github/workflows/ci.yml` finds 6 lines; `just check`
  passes.
- 2026-12-11: fresh read diff: fresh, 4 findings
- 2026-12-11: fixed Minor "`docs/fresh-read.md` and `consolidation.md` give `main` as the
  base": the meta rule says `main` there reads as `develop` for meta work; the shipped
  files stay as they are.
- 2026-12-11: fixed Minor "`docs/template.md` ties the merge into `develop` to a
  release": each meta milestone merges into `develop`.
- 2026-12-11: fixed Minor "the push line and the list of three in the meta rule":
  reworded.
- 2026-12-11: fixed Minor "the `target` link points at nothing after `cargo clean`":
  `mkdir -p target` first.
