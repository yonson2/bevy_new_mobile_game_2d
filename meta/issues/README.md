# Template issues

The work log of the template itself: past, present and future. From 2026.12.4, `main`,
where a game starts, has no `meta/`: a game keeps only its own tracker in `issues/`.

Same format and same tool as a game's tracker (`issues/README.md` has the rules):
`python3 tools/issues.py --dir meta/issues <command>`.
A meta issue's fresh read: `python3 tools/issues.py --dir meta/issues fresh N`.
The board of this tracker: `cd tracker && ISSUES_DIR=meta/issues npm run build`.

<!-- issues:next -->
Next ID: 030
<!-- /issues:next -->

## Active

<!-- issues:active -->
<!-- /issues:active -->

## Open (priority order)

<!-- issues:open -->
- [028] M3: The release script and the develop branch
- [029] M3: Consolidation: M3, the release
<!-- /issues:open -->

## Milestones

<!-- issues:milestones -->
- [x] M0 Template v1
- [x] M1 Upkeep
- [x] M2 Fresh reads
- [ ] M3 Release branch
<!-- /issues:milestones -->

## Milestone goals

- **M0 Template v1:** a clone builds, plays the demo on the desktop, iOS and Android,
  passes its checks, and starts the interview that turns it into a game.
- **M1 Upkeep:** the template follows Bevy and the generators, and takes back what the
  games made from it learn.
- **M2 Fresh reads:** a fresh reader checks the agent's work at the pitch, each intake, each
  issue, each consolidation and the style docs, and an agent in Claude Code, Codex or omp
  can follow the flow.
- **M3 Release branch:** the template's work happens on `develop`; `main` holds only
  releases, without `meta/`, so a game made from the template gets only what makes a
  game.
