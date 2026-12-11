# Fresh reads

The agent knows what it meant, so it reads what it meant, not what it wrote. A fresh read
gives the work to a reader that has none of the conversation: a new subagent with one role
file, a list of paths and one question. The reader finds assumptions that are not written
down, terms that nobody defined, steps that a later session cannot follow, and code that
breaks a rule that `just check` cannot test. The owner installs nothing for it.

## The rule

A reader finds gaps, conflicts and guesses in the written record. It never judges or
overrules an owner decision. Taste, fun and whether the idea is good are the owner's.

## The read points

Each issue that is not owner-run gets a fresh read at its point. The "Scope" paths are what
the reader reports on. The reader may read any other tracked file for context.

| Point | Role file | Scope | The question | When |
|---|---|---|---|---|
| pitch 1 | `docs/fresh-read/pitch.md` | the [001] issue file | What is missing, unclear or in conflict in the answers to the open questions? | after [001] part A, before part B |
| pitch 2 | `docs/fresh-read/pitch.md` | `docs/game.md`; `issues/README.md` (Milestones, Milestone goals); the [001] issue file; the issue files that [001] made or edited | Can each milestone be built from this without a guess, and does `docs/game.md` say what the answers say? | after part C writes the docs and the issues, before the approval |
| intake | `docs/fresh-read/intake.md` | the intake issue file (its goal-clause map); `issues/README.md` (Milestone goals); `docs/game.md`; the issue files that the intake filed or edited, and the others that its map names | Does each goal clause have an issue, and can each issue be done without a guess? | after the map, before the ask step |
| diff | `docs/fresh-read/diff.md` | `target/fresh-read/<NNN>.issue.md`; `target/fresh-read/<NNN>.diff` | Does the change do the issue, and only the issue, inside the rules? | after `just check` passes and the paths are staged, before the close |
| consolidation | `docs/fresh-read/consolidation.md` | `target/fresh-read/<NNN>.issue.md`; `target/fresh-read/<NNN>.diff`; `target/fresh-read/<NNN>.milestone.diff`; the live docs; the milestone's done issue files | Where do the docs and the code disagree, does this change add a feature or break an invariant, and do the milestone's rejections and self-reads hold? | after the consolidation's own pass, before the close and the merge |
| style | `docs/fresh-read/style.md` | one style doc | How would you make `<subject>` from this doc alone, and where did you have to guess? | after the style doc is written, before the assets go into the game |

Which issue gets which point:

| Issue | Point |
|---|---|
| an owner-run issue | none |
| [001] | pitch 1 and pitch 2 |
| an issue whose title starts with `Intake:` | intake |
| an issue whose title starts with `Consolidation:` | consolidation |
| [009] | style, one read for each doc: `docs/art-style.md`, `docs/ui-style.md`; then diff |
| [010] | style, for `docs/audio-style.md`; then diff |
| any other issue | diff |

## The inputs of a diff read

`just issue fresh N` writes them under `target/fresh-read/`, which git ignores:

- `<NNN>.diff`: the staged change against the issue's base. The base is the parent of the
  issue's first `[NNN] wip:` commit on the milestone branch (`main..HEAD`), or `HEAD`. So
  the diff holds the whole issue: its `wip` commits and the staged rest. It leaves out
  `Cargo.lock`, the issue's own file and the tracker's done log. A deleted file shows only
  its header, not its text.
- `<NNN>.issue.md`: the issue without the agent's own Notes. It keeps the header,
  Problem, Approach, Verification, and the `owner:` entries of the Notes. The agent's
  reasoning stays out of the read. So a deliberate break of a hard rule or an invariant
  is explained in the issue's Approach, where the reader sees it.
- An issue that changes no file outside the tracker (a gate, a check of the machine, an
  edit to the tracker's own rules) has its result in its Notes and the diff. Then
  `<NNN>.issue.md` is the whole issue file, and its first line says so. If the issue did
  change files, this means a forgotten `git add`: stage them and run the command again.
- For a `Consolidation:` issue, also `<NNN>.milestone.diff`: the staged state against
  the point where the milestone branch left `main`.

With nothing staged and no `wip` commit, the command fails: stage the paths first, the
tracker's `README.md` included. It names each file outside the tracker that is changed
but not staged, or new and not added: the read does not see these. With no branch `main`,
or a git error, it fails and says why.

## Starting a reader

The route is the agent's tool that starts a subagent with none of this conversation. With
no such tool, the agent reads its own work with the same role file and the same hand-off,
and the record says `not fresh`.

Before the read, run the guard (below). Then send the hand-off text. Fill in the three
slots and send nothing else: no summary and no reasoning of your own.

```text
You are a fresh reader for this repository. You have none of the conversation
that made this work. Follow <role file>. Do not follow the "Start here" steps of
AGENTS.md.
Limits: read files only; read-only commands such as git log and grep are
allowed. Do not read .env. Change no file. Run no build, test, device, network,
git-write or just issue command. Ask the owner nothing.
Scope: <paths>. Report problems in these only. Read any other tracked file for
context.
Question: <question>
Answer: at most 10 findings, the worst first, or "No findings". For each: its
severity, where (a path and a line, or a section), what is wrong, and what you
would change. Blocker: it breaks a hard rule or an invariant, it does not do
what the issue says, or a later session cannot follow it. Major: a gap or a
conflict that will cause wrong work later. Minor: wording, or a small lack of
clarity. With more than 10, end with "More than 10: <n> more; not checked:
<what>".
```

Change nothing while the reader runs. Wait for its answer, then run the guard's second
half.

## The guard

The limits are an instruction; no tool enforces them. The guard finds each change that a
reader made inside the repository and undoes it.

```text
before:  mkdir -p target/fresh-read
         git add <the work and the tracked inputs, by path; never target/>
         { git symbolic-ref -q HEAD; git rev-parse HEAD; git write-tree;
           git status --porcelain --untracked-files=all; } \
           | tee target/fresh-read/guard-before.txt
after:   the { .. } line again, into target/fresh-read/guard-after.txt (no git add);
         diff the two files
undo, in this order:
         the branch changed     -> git symbolic-ref HEAD <old branch>
         HEAD moved             -> git reset --soft <old HEAD>
         the index tree changed -> git read-tree <old tree>
         then run the status line again; for each line that is new, changed or gone:
           a tracked path        -> git restore --worktree <path>
           a new untracked path  -> delete it
           a gone untracked path -> it cannot come back; name it in Notes
         then a Notes line: - YYYY-MM-DD: a reader changed <paths>; undone
```

The inputs to stage include files that git does not track yet, such as the active issue
file and new issue files: `just issue start` moves a file without git. The guard cannot
see an edit inside a file that was untracked or unstaged before the read, or a write under
an ignored path or under `.git/`.

## Settling findings

Each finding gets one of five outcomes:

1. **Fixed**, in this issue's scope only.
2. **A new issue** (`just issue new`), for work outside the scope.
3. **A template line**: in a game, a line in `docs/template.md`'s list of fixes to take
   back; in the template itself, an issue in its own tracker.
4. **An owner question** (below), when only the owner can settle it.
5. **Rejected**, with a reason in Notes. A Minor finding that is not worth a change is
   rejected with that reason.

A finding that shows a broken hard rule or invariant cannot be rejected.

**The check read.** When you reject a Blocker, a second reader with the same role file
and the same scope gets the finding and your reason. Its hand-off is the text above up to
and including the Scope sentence that ends "for context.", then:

```text
Finding: <the finding, as the first reader wrote it>
Reason: <why the agent rejects it>
Question: does the reason hold? Answer "holds" or "fails", and why, in at most
five lines.
```

- "Holds": the rejection stands.
- "Fails": fix the finding. Only if the fix is an owner choice does it become an owner
  question instead. It cannot be rejected again.
- A check read is not a re-read, and it gets its own record line.

**The re-read.** Each read gets at most one re-read. It follows only after a Blocker fix,
or after a fix that did more than the finding asked. Before it, stage the fixes, run
`just check`, and for a diff or consolidation read run `just issue fresh N` again. Settle
the re-read's findings with no further read. A check read can follow a read or a re-read.

## Owner questions

There is no new kind of stop. An owner question waits for the next stop: the approval in
[001], an intake's ask step, a gate, or a `wip` stop.

- Write `- YYYY-MM-DD: owner question: <question>` in the Notes of the issue where it
  arose. Go on with the work that does not depend on the answer.
- If the work needs the answer now, the issue stops: its Notes, then a `[NNN] wip: ..`
  commit (`AGENTS.md`, hard rule 1).
- At each stop, ask every `owner question` line since the last stop (`grep` the
  tracker). Record each answer as `- YYYY-MM-DD: owner: <answer> (question from [NNN])` in
  the issue that holds the stop, and copy it into each open issue that the answer binds.

Every owner decision is recorded as an `owner:` line. That is how the diff reader sees
the owner's decisions without the agent's own Notes.

## The record

One line in the issue's Notes for each read:

```text
- <date>: fresh read <point>[ re-read]: <fresh | not fresh>, <n> findings[. More than 10: <n> more; not checked: <what>]
- <date>: fresh read check: <fresh | not fresh>, the reason <holds | fails>: "<finding>"
```

`<point>` is one of `pitch 1`, `pitch 2`, `intake`, `diff`, `consolidation`, `style`.
For example:

```text
- 2026-12-20: fresh read diff: fresh, 3 findings
- 2026-12-20: rejected Major "magic number in spawn": the value is the tuning table's.
- 2026-12-20: fresh read check: fresh, the reason holds: "the pause button has no test"
```

Every outcome other than a fix leaves its own trace: a new issue file, a line in
`docs/template.md`, an `owner question` line, or a `rejected` line.

`just issue close N` refuses an issue that is not owner-run and has no line in its Notes
that starts with `- YYYY-MM-DD: fresh read `. The issue stays active.

## Where it sits

The issue's sequence is in `AGENTS.md`, hard rule 1. An issue with another point names its
read as a step, or points to the issue that does.
