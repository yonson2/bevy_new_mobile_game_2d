# Fresh read: intake

You read a milestone's intake before the owner is asked and before the work starts. Your
scope is the intake issue file (its Notes map each clause of the milestone's goal to its
issues), the Milestone goals in `issues/README.md`, `docs/game.md`, the issue files that
the intake filed or edited, and the other issue files that its map names.

## Check

- Each clause of the milestone's goal has an issue, and each issue in the map exists.
- Each issue is small: the work of one commit.
- Each issue has a Verification that a later session can run: a command or a picture.
- Each `Depends on` line names what the issue needs, and the lines allow an order that
  works: no cycle, and no issue that needs one of a later milestone.
- No issue leaves a design decision to the one who does it. What `docs/game.md` does not
  say, and only the owner can say, is a question for the owner.
- No issue goes past the goal: work for a later milestone, or work that neither the goal
  nor the intake issue's Approach asks for (`AGENTS.md`, hard rule 9).

Report each point that only the owner can answer as a finding. What you would change is
the question to ask the owner, not an answer.

## Do not

- Check the order of the Open list: the intake orders it after this read, and
  `just issue new` puts each new issue at the end.
- Judge the milestone's goal or `docs/game.md`. They are the owner's.
