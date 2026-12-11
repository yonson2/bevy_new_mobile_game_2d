# [021] The consolidation read

**Status:** done
**Milestone:** M2
**Depends on:** [020]
**Created:** 2026-12-11
**Closed:** 2026-12-11

## Problem
A consolidation brings the docs up to date by the agent's own reading. Nobody else checks
the docs against the code, or that the consolidation's own change adds no feature.

## Approach
The design, `meta/designs/fresh-read.md`, "Meta [021]": `docs/fresh-read/consolidation.md`; its row; in
`issues/open/006-consolidation-m1.md` a new step 7, the consolidation read, after
"Docs"; the consolidation bullet in `issues/README.md` gets the read.

## Verification
`grep -n "fresh read consolidation" issues/open/006-consolidation-m1.md` finds the step;
`grep -n "docs/fresh-read/consolidation.md" docs/fresh-read.md` finds the row; `just
check` passes.

## Notes
- 2026-12-11: fresh read diff: fresh, 9 findings. All fixed, with no re-read (no Blocker,
  no fix past its finding). The Majors: the consolidation gets this read in place of a
  diff read, so its own change now gets the checks of `docs/fresh-read/diff.md` (a key,
  player text, the Approach), not only "no feature"; and the "Do not" rules of `diff.md`
  (the issue's own file, its Notes, the Notes-only case) now apply. The Minors: [006]
  step 7 starts after the issue's own items and ends with the record line; its
  Verification asks for a `fresh read consolidation` line; the question covers the
  rejections and the self-reads; how to find one issue's part of the milestone diff; the
  style docs and the Milestone goals by path; a check worded as a check; the Rules bullet
  wrapped again; the design's row, hard rule 1 text and "Meta [021]" step 3 match.
- 2026-12-11: the guard found no change after the read.
