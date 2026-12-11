# The template

This repository is the template itself.

- Repository: https://github.com/yonson2/bevy_new_mobile_game_2d
- Version: 2026.12.5

In a game made from it, issue [002] replaces the rest of this file with the game's
origin and keeps the two lines above. A game made with "Use this template" has no git
history of the template, so the version line is the record of where it started. Code is
copied, not shared: a game owns its copy and changes it freely. A fix that the template
should also have gets a line here, so the owner can take it back.

## Keeping the template current

The template's work happens on the branch `develop`. Its own work log is `meta/issues/`
there (`python3 tools/issues.py --dir meta/issues ..`): one meta milestone at a time,
each on its own branch from `develop` (`meta/issues/README.md` lists them). Do there:

- a new Bevy release: upgrade, run `just check` and both phone builds;
- a new model investigation (`docs/research/models.md`);
- what the games learned: a pattern or a fix that three games needed belongs here.

Each meta milestone merges into `develop`. In its consolidation, if `git diff --quiet
main HEAD -- . ':!meta'` fails (the milestone, or a pull request merged into `develop`
before the milestone's branch started, changed a file outside `meta/`), it raises the
version (year.month.count) once, unless that version has no tag yet (a release failed);
after the merge, `meta/release.sh` gives `main` a release: `develop`'s files without
`meta/`, one commit on the last release, tagged with the version. The owner pushes
`develop`, `main` and the tag. Otherwise the milestone makes no release.

## Adopting fresh reads in a game made before 2026.12.3

From 2026.12.3 a second agent with none of the conversation reads the agent's work at
fixed points (`docs/fresh-read.md`). A game made before takes it between two issues, with
no issue active. In a clone of the template, `git diff v2026.12.3^1 v2026.12.3 -- <file>`
shows each edit: the tag is the merge of meta M2, and `^1` is `main` before it.

1. Copy `docs/fresh-read.md` and `docs/fresh-read/`.
2. `tools/issues.py`: the `fresh` command and the check in `close`; the `justfile`
   comment of the `issue` recipe.
3. `AGENTS.md`: the fresh-reader paragraph under "Start here", hard rules 1 and 8, the
   `fresh N` command, the "Fresh reads" row, the two bullets of "Working with the owner".
4. `issues/README.md`: the Rules (the sequence, the fresh-read bullet, the intake and
   consolidation clauses, the `owner:` line).
5. `ARCHITECTURE.md`: "Fresh read" in the glossary, and section 7 (the reason for a break
   goes in the Approach); the same reason line in `docs/dev-harness.md`.
6. The seeded issues: the read steps of [004] and [006], open or done (each later intake
   and consolidation follows their steps), and of [009] and [010] while they are open.

To undo it, undo each item.

## Other changes in 2026.12.3

- Check runs make no sound: `audio::Silent` in `src/audio.rs` and `src/dev_tools.rs`,
  hard rule 7 in `AGENTS.md`, a line in `docs/dev-harness.md` and `docs/mobile.md`, the
  `audio` row of `ARCHITECTURE.md`.
- `tools/replay.sh` compares two files: an agent sandbox can refuse `diff` its stdin.
- `docs/dev-harness.md`: a shot needs the GPU, and what to do when a sandbox hides it.
- [001] asks its open questions first, with no options
  (`issues/open/001-gate-the-game.md`). A game made before has done [001].

## Other changes in 2026.12.4

- `main` holds only releases and has no `meta/`: the template's work happens on
  `develop`, and `meta/release.sh` there builds each release (`README.md`,
  "Contribute").
- [002] no longer deletes `meta/` (`issues/open/002-make-the-template-yours.md`). A game
  made before has done [002].
- `tools/check-repo.sh` checks `issues` and each `*/issues` tracker;
  `tools/check-docs.py` checks no `meta/` path; `tools/issues.py` has `--base BRANCH`
  for `fresh`; CI runs on `develop` too.

## Other changes in 2026.12.5

- `README.md` has four badges: CI on `main`, the template version, Bevy and the licence.
  [002] step 5 deletes them in a game (`issues/open/002-make-the-template-yours.md`).
  A game made before has no badges: nothing to take.
