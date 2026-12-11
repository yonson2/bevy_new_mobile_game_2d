# Template issues

The work log of the template itself: past, present and future. A game made from the
template deletes `meta/` in its first issue and keeps its own tracker in `issues/`.

Same format and same tool as a game's tracker (`issues/README.md` has the rules):
`python3 tools/issues.py --dir meta/issues <command>`.
A meta issue's fresh read: `python3 tools/issues.py --dir meta/issues fresh N`.

<!-- issues:next -->
Next ID: 025
<!-- /issues:next -->

## Active

<!-- issues:active -->
<!-- /issues:active -->

## Open (priority order)

<!-- issues:open -->
- [019] M2: Fresh reads at the pitch
- [020] M2: The intake read
- [021] M2: The consolidation read
- [022] M2: The style read
- [023] M2: Test run: Claude Code, Codex and omp in scratch clones
- [024] M2: Consolidation: M2, the release
<!-- /issues:open -->

## Milestones

<!-- issues:milestones -->
- [x] M0 Template v1
- [x] M1 Upkeep
- [ ] M2 Fresh reads
<!-- /issues:milestones -->

## Milestone goals

- **M0 Template v1:** a clone builds, plays the demo on the desktop, iOS and Android,
  passes its checks, and starts the interview that turns it into a game.
- **M1 Upkeep:** the template follows Bevy and the generators, and takes back what the
  games made from it learn.
- **M2 Fresh reads:** a fresh reader checks the agent's work at the pitch, each intake, each
  issue, each consolidation and the style docs, and an agent in Claude Code, Codex or omp
  can follow the flow.
