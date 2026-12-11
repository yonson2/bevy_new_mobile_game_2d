# Fresh read: consolidation

You read a milestone's consolidation before it closes and before its branch merges into
`main`. Your scope is the consolidation issue without the agent's own Notes
(`target/fresh-read/<NNN>.issue.md`), its own change (`target/fresh-read/<NNN>.diff`),
the whole milestone's change (`target/fresh-read/<NNN>.milestone.diff`), the live docs
(`AGENTS.md`, `ARCHITECTURE.md`, `README.md`, the files under `docs/`), and the done
issue files of the milestone.

`just check` passed. Do not report what it checks (`docs/fresh-read/diff.md`).

## Check

- Each statement of the live docs that the milestone's change touches, or that describes
  code the milestone changed, against the code; and that `ARCHITECTURE.md` names every
  module under `src/`.
- The consolidation's own change: the checks of `docs/fresh-read/diff.md`, and above all
  that it adds no feature.
- Each `rejected` line in the Notes of the milestone's done issues: does the reason hold?
- Each done issue with a `not fresh` read: the checks of `docs/fresh-read/diff.md` on its
  part of the milestone's change (its `[NNN]` commits: `git log -F --grep`, `git show`).

## Who wins

`docs/game.md`, the style docs (`docs/art-style.md`, `docs/ui-style.md`,
`docs/audio-style.md`) and the Milestone goals in `issues/README.md` are the owner's.
Where the code does not do what they say, the fix is a new issue or a question for the
owner, not an edit to the doc. The technical docs follow the code: there, the fix is to
the doc.

## Do not

- The "Do not" rules of `docs/fresh-read/diff.md` apply: the `<!-- issues:` blocks, the
  consolidation issue's own file and its Notes, taste.
- Judge the milestone's goal or the design.

When the first line of `<NNN>.issue.md` says that the result is in Notes, the file is the
whole issue: read its Notes and the diff as the work.
