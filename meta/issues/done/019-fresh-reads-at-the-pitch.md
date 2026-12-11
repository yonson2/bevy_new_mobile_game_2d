# [019] Fresh reads at the pitch

**Status:** done
**Milestone:** M2
**Depends on:** [018]
**Created:** 2026-12-11
**Closed:** 2026-12-11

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
- 2026-12-11: fresh read diff: fresh, 5 findings. All fixed, with no re-read (no Blocker,
  no fix past its finding). The Majors: the hand-off has no slot that names pitch 1 or
  pitch 2, so `docs/fresh-read/pitch.md` now tells the read from the question; the pitch
  2 scope missed an issue that [001] edits (M8's intake, its `Depends on` line), so the
  scope is now the issue files that [001] made or edited. The Minors: the session length
  against how long the player plays; "the agent settles each finding", and for an owner
  topic the change is the question to ask; `AGENTS.md`'s guard line said
  `docs/fresh-read/<point>.md`, which the two pitch points share, so it now says "a file
  under `docs/fresh-read/`".
- 2026-12-11: the guard found no change after the read.
- 2026-12-11: the design's point table and guard line now match these two texts.
