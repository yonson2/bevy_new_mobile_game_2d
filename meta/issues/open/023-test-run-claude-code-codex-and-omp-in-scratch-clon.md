# [023] Test run: Claude Code, Codex and omp in scratch clones

**Status:** open
**Milestone:** M2
**Depends on:** [022]
**Created:** 2026-12-11
**Closed:** -

## Problem
No one has checked that Claude Code, Codex and omp can follow the fresh-read flow: start a
fresh subagent, keep a reader to reading, write the record. The design's Open Questions
list four claims about these agents.

## Approach
The design, `meta/designs/fresh-read.md`, "Meta [023]": three scratch clones of `m2` with the shape of a new
game (branch `main`, no remote); the touch test of each agent's write limit; an answer
sheet; [001] to the first issue of M1 in each; a code word for freshness; pass criteria;
at most two runs for each agent. Then a diff read of this issue's own change.

## Verification
Notes hold, for each agent: the flag and its touch test, the pass criteria with their
results, the code-word lines, and the findings with their outcomes; Notes have a
`fresh read diff` line.

## Notes
-
