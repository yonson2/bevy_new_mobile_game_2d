# [024] Consolidation: M2, the release

**Status:** open
**Milestone:** M2
**Depends on:** [023]
**Created:** 2026-12-11
**Closed:** -

## Problem
Meta M2 ends: its work needs a pass of its own, the template needs a new version, a game
made before needs a way to adopt the reads, and the branch must reach `main`.

## Approach
The design, `meta/designs/fresh-read.md`, "Meta [024]": a consolidation pass; `docs/template.md` (the
version, the meta milestone line, the adoption section); the `README.md` sentence; then
the consolidation read with `fresh 24`; close; merge `m2` into `main`. The owner pushes
and tags.

## Verification
`grep -n "docs/template.md" target/fresh-read/024.milestone.diff` finds the file, and the
Notes have a `fresh read consolidation` line; `grep -n "Version:" docs/template.md` shows
the new version; `grep -n "fresh read" README.md` finds the sentence; `just check` passes
on `main` after the merge.

## Notes
-
