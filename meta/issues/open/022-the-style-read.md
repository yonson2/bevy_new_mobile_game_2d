# [022] The style read

**Status:** open
**Milestone:** M2
**Depends on:** [021]
**Created:** 2026-12-11
**Closed:** -

## Problem
The style docs that [009] and [010] write must let a later session make a matching asset.
Nobody checks that a reader can follow them.

## Approach
The design, `meta/designs/fresh-read.md`, "Meta [022]": `docs/fresh-read/style.md`; its row; in
`issues/open/009-gate-the-look.md` a step with one read for each of the two docs, and in
`issues/open/010-gate-the-sound.md` one read, before the assets go into the game.

## Verification
`grep -c "fresh read style" issues/open/009-gate-the-look.md
issues/open/010-gate-the-sound.md` prints 1 for each;
`grep -n "docs/fresh-read/style.md" docs/fresh-read.md` finds the row; `just check`
passes.

## Notes
-
