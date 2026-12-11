# Template issues

The work log of the template itself: past, present and future. From 2026.12.4, `main`,
where a game starts, has no `meta/`: a game keeps only its own tracker in `issues/`.

Same format and same tool as a game's tracker (`issues/README.md` has the rules):
`python3 tools/issues.py --dir meta/issues <command>`.
A meta issue's fresh read: `python3 tools/issues.py --dir meta/issues --base develop
fresh N`. The board of this tracker: `cd tracker && ISSUES_DIR=meta/issues npm run build`.

For meta work, this replaces the merge into `main` in hard rule 2 of `AGENTS.md` and in
the consolidation rule of `issues/README.md`, and `main` in `docs/fresh-read.md` and
`docs/fresh-read/consolidation.md` reads as `develop`: a meta milestone's branch starts
from `develop` and merges into it (`--no-ff`). A meta milestone that changes a file
outside `meta/` raises the version once, in its consolidation (`docs/template.md`), and
ends with `meta/release.sh` on `develop`; one that changes only `meta/` does neither.
The owner pushes `develop`; after a release, also `main` and the tag.

<!-- issues:next -->
Next ID: 030
<!-- /issues:next -->

## Active

<!-- issues:active -->
<!-- /issues:active -->

## Open (priority order)

<!-- issues:open -->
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
