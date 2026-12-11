# [020] The intake read

**Status:** done
**Milestone:** M2
**Depends on:** [019]
**Created:** 2026-12-11
**Closed:** 2026-12-11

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
- 2026-12-11: fresh read diff: fresh, 4 findings. All fixed, with no re-read (no Blocker,
  no fix past its finding). The Major: "work that the goal does not ask for" would flag
  the seeded work of [004], [007] and [012] (the replay scene, the icon, the first-time
  flow), which the goal text does not name; the check is now against the goal and the
  intake issue's Approach. The Minors: the scope is now the issue files that the intake
  filed or edited and the others that its map names; the Rules bullet is wrapped again;
  its steps follow [004]'s order (the read, the ask, the order).
- 2026-12-11: the guard found no change after the read.
- 2026-12-11: the design's point table and its "Meta [020]" step 4 now match.
