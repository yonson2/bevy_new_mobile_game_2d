# [019] Fresh reads at the pitch

**Status:** open
**Milestone:** M2
**Depends on:** [018]
**Created:** 2026-12-11
**Closed:** -

## Problem
[001]'s answers go straight into `docs/game.md` and the milestones. A gap in the answers
is found only when the owner is gone, or in a later milestone.

## Approach
The design, `meta/designs/fresh-read.md`, "Meta [019]": `docs/fresh-read/pitch.md` (pitch 1 and pitch 2);
the two rows in `docs/fresh-read.md`; in `issues/open/001-gate-the-game.md`, pitch read 1
after part A (its owner findings become follow-up questions), pitch read 2 before the
approval, and the two lines in Verification.

## Verification
`grep -n "fresh read pitch 1" issues/open/001-gate-the-game.md` and
`grep -n "fresh read pitch 2" issues/open/001-gate-the-game.md` each find the step and the
Verification line; `grep -c "docs/fresh-read/pitch.md" docs/fresh-read.md` prints at least
2; `just check` passes.

## Notes
-
