# [001] Gate: the game

**Status:** open
**Milestone:** M0
**Depends on:** -
**Created:** 2026-11-10
**Closed:** -

## Problem
This repository is a template with a demo in it. Nobody has said yet what the game is.
Everything after this issue depends on the answers.

## Approach
First start the branch: `git switch -c m0`. Then the agent interviews the owner in
three parts. Record each answer in Notes as `- YYYY-MM-DD: owner: <topic>: <answer>`.
Do not start [002] until every topic has an answer or an explicit "later".

**A. Open questions.** One topic at a time. Give no options: the owner says what the game
is, in their own words, before the agent suggests anything. Ask follow-up questions until
the answer is clear.
1. **The pitch.** The genre, the core loop in one sentence (what the player does each
   10 seconds, each minute, each session), the session length, the games it looks up to,
   and what is new in it.
2. **The player.** For whom: who plays it, where, for how long at a time, and what they
   play now.
3. **The pillars.** Three things the game must be, and three it will not be.
4. **The scope of version 1.** The content list (levels, enemies, modes, items), and what
   waits for later.

Then the fresh read pitch 1 (`docs/fresh-read.md`). Ask the findings that are the
owner's as follow-up questions now.

**B. Concrete choices.** One topic at a time: two or three concrete options and a
recommendation for each.
5. **The name and the id.** The name under the icon, and the bundle id
   (`com.company.game`). They go into `Cargo.toml` in [002].
6. **The look.** Pixel art or another 2D style (`canvas::STYLE`: `Pixel` or `Smooth`).
   Portrait is the template's default; say so if the game is landscape. Reference
   pictures and a mood. The style itself is M2's work, not this issue's.
7. **The sound.** The music's mood, and voices or none.
8. **The platforms.** iOS, Android or both; the owner's test phones.
9. **Money.** How the game earns: free, paid, ads or purchases (ads and purchases need
   their own issues and store setup).
10. **The same run from a seed.** The template keeps gameplay deterministic (replays,
    daily seeds, the replay check). Keep it unless the owner has a reason.
11. **The issue board.** `tracker/` is a web page of this tracker. Keep it, or delete it.
12. **Languages.** English only, or more (`src/strings.rs` has one table a language).

**C. Write and approve.**
Then write the result:
- `docs/game.md`: the pitch, the player, the loop, the pillars, the scope, the answers.
- The milestones: M3 to M7 are for the content, as few as the scope needs. For each one
  that the game uses, M3 too: its line in the Milestones list and its goal in
  `issues/README.md`, an intake issue and a consolidation issue
  (`just issue new "Intake: M4 Daily run" -m M4 -d 018`). An intake depends on the
  consolidation of the milestone before it: M3's on [011], and M8's intake [012] on the
  last content milestone's consolidation (edit its `Depends on` line). Put the new issues
  in their place in the Open list.
- Then the fresh read pitch 2 and its fixes. The approval also asks the open owner
  questions.
- The owner reads `docs/game.md` and the milestone goals, and approves them.

## Verification
`docs/game.md` exists and the owner approved it; each topic above has a dated answer in
Notes; Notes have a `fresh read pitch 1` line and a `fresh read pitch 2` line;
`just issue check` passes with the new milestones.

## Notes
-
