# [020] The intake read

**Status:** open
**Milestone:** M2
**Depends on:** [019]
**Created:** 2026-12-11
**Closed:** -

## Problem
An intake files a milestone's issues and maps the goal to them. Nobody checks the map or
the issues before the owner's ask step.

## Approach
The design, `meta/designs/fresh-read.md`, "Meta [020]": `docs/fresh-read/intake.md`; its row; in
`issues/open/004-intake-m1-greybox-loop.md` a new step 4, the intake read, before the
ask step; the intake bullet in `issues/README.md` gets the read.

## Verification
`grep -n "fresh read intake" issues/open/004-intake-m1-greybox-loop.md` finds the step;
`grep -n "fresh reader" issues/README.md` finds the intake clause;
`grep -n "docs/fresh-read/intake.md" docs/fresh-read.md` finds the row; `just check`
passes.

## Notes
-
