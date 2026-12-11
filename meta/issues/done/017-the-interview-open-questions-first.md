# [017] The interview: open questions first

**Status:** done
**Milestone:** M2
**Depends on:** -
**Created:** 2026-12-11
**Closed:** 2026-12-11

## Problem
The interview in [001] gives two or three options for every topic. For the pitch, the
player, the pillars and the scope, the agent's options steer the owner before the owner
has said what the game is. The owner asked that the pitch follow the brainstorm's way:
open questions first, options only for the concrete choices. Meta M2 also needs its
branch, its design and its issues.

## Approach
The design, `meta/designs/fresh-read.md`, "Detailed Implementation Plan", "Meta [017]":
- Branch `m2`. Commit the design. File meta [018] to [024] with their bodies.
- `issues/open/001-gate-the-game.md`: the interview in three parts. A: open questions,
  no options (the pitch, the player, the pillars, the scope). B: concrete choices with
  options and a recommendation. C: write and approve. Each answer is an `owner:` line.
- `docs/game.md`: the stub names the player.
- `AGENTS.md`, "Working with the owner": "the design" defined; no options for [001]'s
  open questions.
- `README.md`, "Start a game", step 2: the new order.

## Verification
`git ls-files meta/designs/fresh-read.md` prints the path;
`grep -n "A. Open questions" issues/open/001-gate-the-game.md` and
`grep -n "The player" issues/open/001-gate-the-game.md` each find a line;
`grep -n "the player" docs/game.md README.md` finds both; `python3 tools/issues.py --dir
meta/issues check` passes and the Open list has meta [018] to [024]; `just check` passes.

## Notes
- 2026-12-11: owner: implement the design without stops; the reason for a deliberate
  break goes in the issue's Approach (hard rule 8); the test run in [023] may start
  `claude -p`, `codex exec` and `omp -p` without asking again.
- 2026-12-11: no fresh read here: the procedure lands in [018], and the close check with it.
