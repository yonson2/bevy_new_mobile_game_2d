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
from `develop` and merges into it (`--no-ff`). A meta milestone whose consolidation
finds files outside `meta/` that differ from `main`'s raises the version once there and
ends with `meta/release.sh` on `develop` (`docs/template.md` has the test); otherwise it
does neither.
The owner pushes `develop`; after a release, also `main` and the tag.

<!-- issues:next -->
Next ID: 033
<!-- /issues:next -->

## Active

<!-- issues:active -->
<!-- /issues:active -->

## Open (priority order)

<!-- issues:open -->
- [031] M4: README badges
- [032] M4: Consolidation: M4, the release
<!-- /issues:open -->

## Milestones

<!-- issues:milestones -->
- [x] M0 Template v1
- [x] M1 Upkeep
- [x] M2 Fresh reads
- [x] M3 Release branch
- [ ] M4 README badges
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
- **M4 README badges:** the template's README shows whether CI passes on `main`, the
  template version, the Bevy version and the licence; no badge needs a secret, and a
  game's [002] drops them with the template's README.
