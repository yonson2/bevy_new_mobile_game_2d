# [021] The consolidation read

**Status:** open
**Milestone:** M2
**Depends on:** [020]
**Created:** 2026-12-11
**Closed:** -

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
-
