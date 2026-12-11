# [022] The style read

**Status:** done
**Milestone:** M2
**Depends on:** [021]
**Created:** 2026-12-11
**Closed:** 2026-12-11

## Problem
The style docs that [009] and [010] write must let a later session make a matching asset.
Nobody checks that a reader can follow them.

## Approach
The design, `meta/designs/fresh-read.md`, "Meta [022]": `docs/fresh-read/style.md`; its row; in
`issues/open/009-gate-the-look.md` a step with one read for each of the two docs, and in
`issues/open/010-gate-the-sound.md` one read, before the assets go into the game.

## Verification
`grep -c "fresh read style" issues/open/009-gate-the-look.md
issues/open/010-gate-the-sound.md` prints 2 for each (the step and the Verification
line);
`grep -n "docs/fresh-read/style.md" docs/fresh-read.md` finds the row; `just check`
passes.

## Notes
- 2026-12-11: fresh read diff: fresh, 6 findings. All fixed, with no re-read (no Blocker,
  no fix past its finding). The Majors: a guess in a style doc is often a choice of the
  look or the sound, which is the owner's, so `docs/fresh-read/style.md` now asks for the
  question to the owner, and [009] and [010] make such a fix an owner question before the
  assets go in; [009] and [010] put code in the game with no read of it, so each now ends
  with a diff read, and the point table says "then diff". The Minors: [009] and [010]
  Verification ask for their record lines; the lists name the reference files, the
  outline and shading, the key, the length and the voice id; which files may fill a gap;
  the recipe comes first, and every guess is Major in this read.
- 2026-12-11: the Verification now expects 2 matches per file, not 1: the reader's
  finding 3 put a `fresh read style` line in each Verification. The design matches.
- 2026-12-11: the guard found no change after the read.
