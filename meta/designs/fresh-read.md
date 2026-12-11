# Fresh reads: a second reader for the agent's work

-   **Author:** Peter
-   **Status:** Proposed (revised after the review of 2026-12-11)
-   **Date:** 2026-12-11

--------------------------------------------------------------------------------

## Overview

`bevy_new_mobile_game_2d` is a template for 2D phone games. An AI coding agent builds
the game and the game's owner makes the decisions. The agent works alone between the
owner's stops and follows the issue tracker under `issues/`.

**Two trackers.** `issues/` is the game's tracker: its issues are written [001], [004]
and so on. `meta/issues/` is the template's own tracker: its issues are written meta
[011], meta [016] and so on. Both use `tools/issues.py`. This design's milestone is
**meta M2**; the game's M2 is "Style lock", a different thing. Issue [002] deletes
`meta/` in a game, so a game never has the meta tracker.

**Terms.** `ARCHITECTURE.md`, section 9 "Glossary", defines Gate, Owner-run, Intake,
consolidation, Sidecar and Ledger. A **stop** is a point where the agent waits for the
owner. Four exist today: the approval at the end of [001], an intake's ask step, a gate,
and a `wip` stop (hard rule 1: an issue that must wait commits `[NNN] wip: ..` and
stays active). **omp** is a terminal coding agent; its command is `omp`.

Today two things read the agent's work. `just check` runs the mechanical checks, and the
owner looks at the work at the stops. No one reads a pitch, a milestone plan or a diff
the way a new person would before the owner sees it.

This design adds a **fresh read**. At fixed points in the flow, the agent starts a new
subagent that has none of the conversation. It gives the subagent a fixed hand-off: one
role file, a list of paths and one question. The reader answers with findings. The agent
settles each finding by a written rule and records the read in the issue's Notes.

The owner installs nothing and learns no command. The owner sees three changes:

-   [001] asks open questions about the game first, and gives options only for the
    concrete choices (Goal 7).
-   A finding that only the owner can settle comes as a question at the next stop.
-   `README.md` has one sentence on fresh reads.

The idea comes from the Elephant-Goldfish Model (EGM): one agent holds the context and
writes, and readers with no context review. The template uses the idea in its own words.
It does not use the EGM plugin, its commands or its text.

## The Problem

1.  **The writer cannot see its own gaps.** The agent knows what it meant, so it reads
    what it meant, not what it wrote. A new reader finds assumptions that are not
    written down, terms that nobody defined, and steps that a later session cannot
    follow. It also finds code that breaks a rule that `just check` cannot test.
2.  **The evidence.**
    -   Meta [011] (committed): a fresh agent ran the interview in a clone and reported
        each place where it had to guess. Its Notes list 8 fixes to the instructions.
        This was done one time, by hand.
    -   The brainstorm for this design (in `concepts_brief.md`, which is not committed;
        the points are quoted here): seven fresh readers found five blockers that the
        author had missed.
        1.  The plan exempted gates from review, but three of its review points were
            inside gates ([001], [009], [010]).
        2.  No method started a fresh reader the same way in every agent.
        3.  The "Start here" steps of `AGENTS.md` would take over a reader: a pitch
            reader could start an interview.
        4.  A collected owner stop conflicted with hard rule 4 and had no unit.
        5.  The diff review had no input, no place in the sequence and no stop rule.
3.  **The owner is the only other reader, and only at stops.** A gap found at a stop
    costs owner time. A gap that nobody finds costs a later milestone.
4.  **The pitch interview gives options too early.** Today [001] gives "two or three
    concrete options and a recommendation" for every topic. For the pitch, the player,
    the pillars and the scope, the agent's options steer the owner toward the agent's
    ideas before the owner has said what the game is. The owner asked that the pitch
    follow the brainstorm's way: open questions first, options only for concrete
    choices (owner decision 2026-12-11, below).

## Owner decisions

The owner made these decisions on 2026-12-11. This file is their committed record
(meta [017] commits it).

-   The template uses the ideas of EGM, not the plugin. The owner of a game must not need
    to install EGM or learn its commands.
-   It works in any agent that reads `AGENTS.md`: Claude Code, Codex, omp and others.
-   Few owner stops. The agent aims to work alone; the number of stops differs from game
    to game.
-   Token cost is not a concern.
-   The template is opinionated: no measured comparison of the new flow with the old one.
-   The reads cover the pitch and every step of the game's development.
-   The pitch uses the brainstorm's way: open questions first, then the concrete choices
    with options.
-   Meta artifacts stay out of `docs/`: this design lives in `meta/designs/`.
-   The owner accepted the brainstorm's answers, among them: a read starts through the
    agent's subagent tool (no separate agent CLI); no agent folders; a self-read when
    there is no subagent tool; a read at every issue; two pitch reads; one record line in
    Notes with a tool check.
-   The template is MIT-0 and promises that a game owes no notice. EGM is Apache-2.0, so
    no EGM text goes into the template.
-   After the review: the read at the consolidation is the "consolidation read"; a
    rejected Blocker goes to a check read; the agent does not decide owner choices
    ("decided, say no to change it" is removed) and "the design" stays on the owner's
    list; the diff reader gets the issue without the agent's own Notes; the intake and
    consolidation steps stay where they are.

## Goals

1.  **Fresh reads at six points**, under one rule: *a reader finds gaps, conflicts and
    guesses in the written record. It never judges or overrules an owner decision.*
    -   **pitch 1**, in [001]: the owner's answers to the open questions.
    -   **pitch 2**, in [001]: `docs/game.md`, the milestone goals and the new issues.
    -   **intake**, in each `Intake:` issue: the map of goal clauses and the filed issues.
    -   **diff**, in every other issue: its staged change, for what `just check` cannot
        see.
    -   **consolidation**, in each `Consolidation:` issue: the docs against the code,
        and the consolidation's own change.
    -   **style**, in [009] and [010]: can a reader follow the style doc?
2.  **Nothing for the owner to learn.** No plugin, no command, no setting.
3.  **Agent-agnostic.** A test run in scratch clones, one for each of Claude Code, Codex
    and omp, follows the flow from [001] to the first issue of M1. Each run reports
    every place where the agent guessed or fell back.
4.  **No new kind of owner stop.** An owner question waits for the next stop. A question
    that the work needs now stops the issue with a `wip` commit, as hard rule 1 says
    today.
5.  **A record that a tool enforces.** `just issue close N` refuses an issue that is not
    owner-run and has no fresh-read line in its Notes. This works in both trackers.
6.  **A reader does not change the work.** This is an instruction to the reader, plus a
    guard: the agent detects each change that a reader made inside the repository and
    undoes it. The limits on commands are instructions only; no tool enforces them.
7.  **A new interview style for [001].** Open questions for the pitch, the player, the
    pillars and the scope. Options with a recommendation for the concrete choices.

## Non-Goals

-   The EGM plugin, EGM commands, EGM text, or EGM words ("Elephant", "Goldfish",
    "brief", "drift", "round") in the template's docs. This meta design may name EGM as
    the origin.
-   Agent folders for one harness (`.claude/agents/` and others), or one copy of the
    roles for each harness.
-   A measured comparison of the new flow with the old one.
-   A new kind of owner stop, a new tracker state, or several active issues at once.
-   An agent that decides an owner choice and lists it for later.
-   Readers that judge taste, fun, or whether the idea is good. That is the owner's.
-   A fresh read as an issue's Verification. Verification stays a command or a picture.
-   A review of the owner's verdict at a gate.
-   Pitch briefs or milestone designs as documents. The pitch's record is [001]'s Notes;
    an intake's plan is the goal-clause map in its Notes.
-   Game facts or copied rules inside role files.
-   A `just` recipe that starts a separate agent CLI.
-   A consolidation read for M0 and M9: neither has a `Consolidation:` issue ([003]
    closes M0; M9 ends with the owner's send to review).

## Open Questions

Each of these is a claim about an agent that no one has checked. Meta [023], the test
run, checks each one and records the result.

-   **A subagent tool in each agent.** The design assumes that Claude Code, Codex and omp
    can each start a subagent with none of the conversation. If one cannot, that agent
    uses the self-read (CUJ 4).
-   **Freshness.** A subagent may get part of the conversation in some agents. The test
    run checks it with a code word (meta [023]).
-   **Subagents and `AGENTS.md`.** The brainstorm saw a Claude Code subagent load
    `AGENTS.md`. Codex and omp are not checked. The design does not depend on the answer:
    the limits are in the hand-off text and in the guard line of `AGENTS.md`.
-   **The flags that keep each test agent's writes inside its clone.** `codex exec` has
    `--sandbox workspace-write`. `claude -p` and `omp -p` (it has `--approval-mode`) are
    not checked. Meta [023] tests each flag before a run.

The answers of meta [023] (2026-12-11; its Notes have the detail):

-   **A subagent tool**: each agent has one (Claude Code `Agent`, Codex `multi_agent`,
    omp `task`). No run needed the self-read.
-   **Freshness**: 25 readers wrote their first line; each wrote "no code word".
-   **Subagents and `AGENTS.md`**: Codex readers have it in their starting context, omp
    readers cite it, and Claude Code readers read it with a tool (`claude -p` in a folder
    that was never trusted loads no project file).
-   **The flags**: Claude Code's sandbox settings; Codex `workspace-write` with `.git` as
    a writable root (its sandbox hides the GPU), or `sandbox-exec` around
    `--dangerously-bypass-approvals-and-sandbox`; omp, which has no write sandbox, under
    `sandbox-exec`. Each passed its touch test.

## Critical User Journeys (CUJs)

### CUJ 1: A new owner pitches a game

-   **Given**: a fresh clone; `docs/game.md` says "Not written yet"; any agent that reads
    `AGENTS.md`.
-   **When**: the owner starts the agent.
-   **Then**: the agent asks open questions about the pitch, the player, the pillars and
    the scope, and records each answer as an `owner:` line. It runs pitch read 1 on the
    [001] file and asks the findings that are the owner's as follow-up questions in the
    same sitting. It asks the concrete choices with options and a recommendation. It
    writes `docs/game.md`, the milestone goals and the new issues, runs pitch read 2,
    and fixes what is its own to fix. It stops one time for the approval; that stop also
    asks the open owner questions. [001]'s Notes have a `fresh read pitch 1` line and a
    `fresh read pitch 2` line.

### CUJ 2: A milestone intake

-   **Given**: the intake of M1 ([004]) is active; [003] is done.
-   **When**: the agent has filed the milestone's issues and mapped each goal clause to
    them in Notes.
-   **Then**: an intake read of the map and the filed issues runs before the intake's ask
    step. The agent applies the fixes. Owner questions go into the ask step. There is no
    extra stop.

### CUJ 3: A normal issue

-   **Given**: the agent finished an issue's work and `just check` passes.
-   **When**: it stages explicit paths and runs `just issue fresh N`.
-   **Then**: a diff read of the staged change against the issue runs. The agent settles
    each finding. A re-read runs only after a Blocker fix or a fix that did more than the
    finding asked, and at most one time. The agent writes the record line, closes the
    issue and commits. `just issue close N` refuses the issue if the record line is
    missing.

### CUJ 4: An agent with no subagent tool

-   **Given**: an agent that cannot start a subagent.
-   **When**: a fresh read is due.
-   **Then**: the agent reads its own work with the same role file and hand-off. The
    record line says `not fresh`. The consolidation read looks again at each `not fresh`
    issue of the milestone.

### CUJ 5: A reader that changes the work

-   **Given**: a subagent that loaded `AGENTS.md`, whose "Start here" says to take the
    active issue.
-   **When**: it starts as a reader.
-   **Then**: the guard line at the top of "Start here" and the limits in the hand-off
    keep it to reading. If it changes a file, stages a file or commits anyway, the agent
    detects the change after the read, undoes it, and writes a line in Notes.

### CUJ 6: A consolidation

-   **Given**: M1's gate [005] is done, and its consolidation [006] is active.
-   **When**: the agent has done its own pass, steps 1 to 6 (the docs step included).
-   **Then**: the agent stages its change and runs `just issue fresh 6`, which writes the
    consolidation's own diff and the milestone's diff. A consolidation read checks the
    live docs against the code, checks that the consolidation's own change adds no
    feature and keeps the invariants, and looks again at each rejected finding and each
    `not fresh` read of the milestone. The owner's docs (`docs/game.md`, the style docs,
    the milestone goals) win over the code: a gap becomes a new issue or an owner
    question, because a consolidation adds no feature. Technical docs follow the code.
    Then the consolidation closes and merges.

## Technical Plan (Architecture)

### 1. The rule and the six read points

*A reader finds gaps, conflicts and guesses in the written record. It never judges or
overrules an owner decision.*

This table is the one source for the inputs of each read. The "Scope" paths are what the
reader reports on. The reader may read any other tracked file for context.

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

The style read does not judge the look or the sound. The reader's list of guesses is the
result: each guess is a Major finding, and its fix is a change to the doc. The subject is
one that the pilot or the takes did not make, so the reader cannot copy a prompt. [009]
has two style reads, one for each doc; each read is its own read for the re-read rule
(section 5).

### 2. The files

```text
docs/fresh-read.md                  the procedure: the tables above, the hand-off text,
                                    the guard, settling, owner questions, the record
docs/fresh-read/pitch.md            one role file for each kind of point: what it
docs/fresh-read/intake.md           checks, and what it does not judge
docs/fresh-read/diff.md
docs/fresh-read/consolidation.md
docs/fresh-read/style.md
tools/issues.py                     `fresh N` writes the diff read's inputs;
                                    `close N` refuses an issue with no record line
```

All are under `docs/`, so `tools/check-docs.py` checks their size and their paths. A role
file names live docs by section ("`ARCHITECTURE.md`, section 7"). It copies no rule and
holds no game fact, so it stays true for every game. A shipped doc writes every path in
full (`docs/fresh-read/pitch.md`, not `pitch.md`), because the docs check looks for a bare
name at the repository root. A planned path uses a `<placeholder>`, which the check skips.
No shipped doc names a `meta/` path, because [002] deletes `meta/`. The one exception is
`docs/template.md`, which already names `meta/issues/`: [002] replaces that part of it in
a game.

### 3. Starting a reader

```text
 agent                                         reader (new subagent)
 -----                                         ---------------------
 stage the work and the inputs (explicit paths)
 note HEAD, the index, the file status
 fixed hand-off text  ---------------------->   follows its role file
   role file, scope paths, question            reads the scope, and other files
                                               for context; changes nothing
                          <------------------   findings, or "No findings"
 compare HEAD, the index, the file status;
 undo each change, note it in Notes
 settle each finding (section 5)
```

-   **The route.** The agent's tool that starts a subagent with none of this
    conversation. The doc names the capability, not a tool name, so it reads the same in
    every agent. With no such tool, the agent reads its own work with the same role file
    and hand-off, and the record says `not fresh`.
-   **The hand-off text** is fixed in `docs/fresh-read.md`. The agent fills in three
    slots (the role file, the scope paths, the question) and sends nothing else: no
    summary and no reasoning of its own. The text holds the limits, the answer format
    and the severities, so the reader needs no other doc. The check read (section 5) has
    its own fixed text with two more slots.
-   **The limits** are written in full in two places only: the hand-off text and the
    guard line at the top of "Start here" in `AGENTS.md`. Every other doc points to them.
    The limits: read files only (read-only commands such as `git log` and `grep` are
    allowed); do not read `.env`; change no file; run no build, test, device, network,
    git-write or `just issue` command; ask the owner nothing.
-   **The guard.** The limits are an instruction. The guard detects a break inside the
    repository and undoes it:
    1.  Before the read, the agent stages its work and the read's tracked inputs by
        explicit path. This includes untracked files such as the active issue file and
        new issue files, because `just issue start` moves the file without git. Files
        under `target/` are inputs too, but git ignores them and they are not staged.
    2.  The agent records four values in a file and in its own context: the branch,
        HEAD, the index (as a tree id), and the file status (every untracked file listed
        on its own).
    3.  The agent changes nothing while the reader runs.
    4.  After the read, the agent records the four values again, with no new staging,
        and compares. Each difference is the reader's. The agent undoes the branch, then
        HEAD, then the index, and then each status line that is new, changed or gone
        (the commands are in the Detailed Plan). It writes a Notes line.
    The guard cannot see an edit inside a file that was untracked or unstaged before the
    read, a write under an ignored path or under `.git/`, and it cannot bring back an
    untracked file that the reader deleted (Risks).
-   **The diff files.** `just issue fresh N` writes the diff read's inputs under
    `target/fresh-read/`, which git ignores:
    -   `<NNN>.diff`: the staged change against the issue's base. The base is the parent
        of the issue's first `wip` commit on the milestone branch, or `HEAD` when it has
        none. So the diff holds the whole issue: its `wip` commits and the staged rest.
    -   `<NNN>.issue.md`: the issue file without the agent's own Notes. It keeps the
        header, Problem, Approach, Verification, and the Notes entries that record an
        owner decision (`owner:` lines, section 6, with their indented continuation
        lines). The agent's reasoning stays out of the read. So a deliberate break of a
        hard rule or an invariant (a replay-hash change, for example) is explained in
        the issue's Approach, where the reader sees it, not only in Notes.
    -   An issue whose result is in its Notes (a gate, a check of the machine) changes no
        file outside the tracker. For it, `<NNN>.issue.md` is the whole issue file, with
        a first line that says so, because the Notes are the work to read.
    -   For a `Consolidation:` issue, also `<NNN>.milestone.diff`: the staged state
        against the point where the milestone branch left `main`.
    -   The diffs leave out `Cargo.lock` and the tracker's own output for this issue: the
        issue file (the reader gets it as `<NNN>.issue.md`) and `done-log.md`. They keep
        everything else, `issues/` included, because in a game an issue that edits the
        tracker's Rules is real work. A deleted file shows as one line, not its whole
        text.
    -   With nothing staged since HEAD, the command fails, so a forgotten `git add` does
        not give an empty read. After a `wip` commit, it warns instead, because the diff
        still holds the committed part.
    -   With no branch `main`, or a git command that fails, the command fails and says
        why. It never falls back to a base that it did not find.

### 4. What a reader returns

At most 10 findings, the worst first, or "No findings". Each finding: its severity,
where (a path and a line, or a section), what is wrong, and what the reader would change.
With more than 10, the answer ends with one line: "More than 10: <n> more; not checked:
<what>". The agent copies that line into the record line. If the test run shows a read that could
not finish, a later issue splits large reads; this design does not.

-   **Blocker:** breaks a hard rule or an invariant, does not do what the issue says, or
    a later session cannot follow it.
-   **Major:** a gap or a conflict that will cause wrong work later.
-   **Minor:** wording, or a small lack of clarity.

### 5. Settling findings

Each finding gets one of five outcomes:

1.  **Fixed**, in this issue's scope only.
2.  **A new issue** (`just issue new`), for work outside the scope (`issues/README.md`,
    "Rules").
3.  **A template line** in `docs/template.md`'s list of fixes to take back (in a game).
4.  **An owner question** (section 6), when only the owner can settle it.
5.  **Rejected**, with a reason in Notes. A Minor finding that is not worth a change is
    rejected with that reason.

A finding that shows a broken hard rule or invariant cannot be rejected.

**The check read.** When the agent rejects a Blocker, a second reader with the same role
file and the same scope gets the finding and the agent's reason, in its own fixed
hand-off, and answers whether the reason holds:

-   "Holds": the rejection stands.
-   "Fails": the agent fixes the finding. Only if the fix is an owner choice does it
    become an owner question instead. It cannot be rejected again.
-   A check read does not count as a re-read. It gets its own record line.

**The re-read.** Each read gets at most one re-read. It follows only after a Blocker
fix, or after a fix that did more than the finding asked. Before it, the agent stages the
fixes and, for a diff or consolidation read, runs `just issue fresh N` again. The agent
settles the re-read's findings with no further read. A check read can follow a read or a
re-read.

### 6. Owner questions

No new kind of stop. An owner question waits for the next stop: the approval in [001], an
intake's ask step, a gate, or a `wip` stop.

-   The agent writes `- YYYY-MM-DD: owner question: <question>` in the Notes of the issue
    where it arose, and goes on with the work that does not depend on the answer.
-   If the work needs the answer now, the issue stops: its Notes, then a
    `[NNN] wip: ..` commit (hard rule 1). That is a stop that exists today.
-   At each stop, the agent asks every `owner question` line since the last stop (it
    finds them with `grep` in the tracker). It records each answer as
    `- YYYY-MM-DD: owner: <answer> (question from [NNN])` in the issue that holds the
    stop, and copies it into each open issue that the answer binds.

The owner's list of choices stays as `AGENTS.md`, "Working with the owner", has it: the
design, the look, the sound, money, the stores. "The design" means what `docs/game.md`
says: the pitch, the player, the core loop, the pillars, the scope. The agent decides
alone what a senior engineer would decide alone, as today.

Every owner decision, from a question or not, is recorded as an `owner:` line. That is how
the diff reader sees the owner's decisions without the agent's own Notes (section 3).

### 7. The record and its check

The format of a record line:

```text
- <date>: fresh read <point>[ re-read]: <fresh | not fresh>, <n> findings[. More than 10: <n> more; not checked: <what>]
- <date>: fresh read check: <fresh | not fresh>, the reason <holds | fails>: "<finding>"
```

`<point>` is one of `pitch 1`, `pitch 2`, `intake`, `diff`, `consolidation`, `style`.
Examples:

```text
- 2026-12-20: fresh read diff: fresh, 3 findings
- 2026-12-20: rejected Major "magic number in spawn": the value is the tuning table's.
- 2026-12-20: fresh read check: fresh, the reason holds: "the pause button has no test"
```

Every outcome other than a fix leaves its own trace: a new issue file, a line in
`docs/template.md`, an `owner question` line, or a `rejected` line. So the record line
holds no count for each outcome.

**The check.** `just issue close N` refuses an issue that is not owner-run and has no
line in its `## Notes` that starts with `- YYYY-MM-DD: fresh read `. The issue stays
active. This works the same in both trackers. Issues closed before the check existed are
never checked again, so the check needs no date and no adoption setting.

### 8. Where each read sits

```text
[001]   part A open questions -> pitch read 1 -> follow-ups -> part B choices
        -> part C writes docs and issues -> pitch read 2 -> fixes -> ONE approval stop
Intake  goal + game.md -> file issues -> map clauses in Notes -> intake read -> fixes
        -> ask step (owner questions join it) -> order -> branch
Issue   start -> work -> just check -> stage -> just issue fresh N -> diff read
        -> fixes -> stage -> Notes + record line -> close -> just check -> commit
Consol. steps 1-6 (its own pass) -> just check -> stage -> just issue fresh N
        -> consolidation read -> fixes -> close -> merge
Style   [009]: approval -> write the docs -> a style read for each doc -> assets in game
        [010]: pick -> write the doc -> style read -> picks in game
```

Hard rule 1 in `AGENTS.md` and "One issue, one commit" in `issues/README.md` get the
issue's sequence in full (the text is in the Detailed Plan). The intake and the
consolidation steps stay in [004] and [006]; each gets its read as a step. The Rules
bullets for the intake and the consolidation get one clause each, so an intake that [001]
makes from the blank `TEMPLATE.md` finds the read too.

### 9. [001] in three parts

-   **A. Open questions:** the pitch, the player ("for whom"), the pillars, the scope.
    No options: the owner says it in their own words. Pitch read 1 follows.
-   **B. Concrete choices, with options and a recommendation:** the name and the id, the
    look, the sound, the platforms, money, the seed rule, the board, languages.
-   **C. Write and approve:** `docs/game.md`, the milestones, pitch read 2, then one
    approval stop.

This goes in its own issue (meta [017]), before the reads, because it does not need them.

### 10. Other text

-   `AGENTS.md`: the guard line at the top of "Start here"; hard rule 1's full sequence;
    hard rule 8's reason goes in the issue's Approach; in "Working with the owner", "the
    design" defined, the open questions of [001], and the `owner:` line format; a
    Commands row; a "Where to read more" row.
-   `ARCHITECTURE.md`, section 7, and `docs/dev-harness.md`: a deliberate break is
    explained in the issue's Approach (section 3, `<NNN>.issue.md`).
-   `issues/README.md`: the "One issue, one commit" sequence; a Rules bullet for fresh
    reads; a clause in the intake and consolidation bullets; the `owner:` line in the
    Notes bullet.
-   `ARCHITECTURE.md`: "Fresh read" in the glossary.
-   `README.md`: the interview's new order ("Start a game", step 2), and one sentence on
    fresh reads.
-   `docs/template.md`: the version, the meta milestone, and the adoption list.

## Alternatives Considered

Each alternative states the trade-off that decided it. "Owner" means a decision in
"Owner decisions" above; "drafting" and "review" mean a decision made on 2026-12-11 in
that phase.

### From the brainstorm

#### A. Require the EGM plugin

-   **Pros**: the full EGM flow; EGM's maintainers keep it current.
-   **Cons**: every owner installs a plugin for each agent and learns its commands; the
    template follows EGM's file names and versions.
-   **Decision**: rejected (owner). The cost falls on every game owner, and the owner
    must not need to know EGM.

#### B. Copy EGM's skills and personas into the repository

-   **Pros**: no install; prompts that others have used.
-   **Cons**: Apache-2.0 text in rules and docs that each game edits and keeps.
-   **Decision**: rejected (owner). The licence notice breaks the MIT-0 promise that a
    game owes no notice.

#### C. A trial that measures the new flow against the old interview

-   **Pros**: evidence that the flow helps.
-   **Cons**: two full runs of [001] for each comparison; no agreed measure of "better".
-   **Decision**: rejected (owner: the template is opinionated). The cost is high and
    the result has no agreed measure. Goal 3's test run is different: it checks only
    that an agent can follow the instructions.

#### D. Agent folders for each harness (`.claude/agents/` and others)

-   **Pros**: named reader types; some agents then enforce read-only tools.
-   **Cons**: one copy of the roles for each agent; the copies come apart; outside the
    docs check; an agent with no folder falls back without a warning.
-   **Decision**: rejected (owner: agent-agnostic). Enforced read-only tools do not
    outweigh one copy of the roles for each agent.

#### E. Role files in a new top-level folder (`agents/`, `reviewers/`)

-   **Pros**: easy to find.
-   **Cons**: `tools/check-docs.py` checks only the root docs and `docs/**`.
-   **Decision**: rejected (brainstorm). The size and path checks matter more than the
    folder name.

#### F. A pitch brief file, or a milestone design doc under `docs/`

-   **Pros**: a separate document for each design.
-   **Cons**: one more live doc for each milestone that can go out of date; the docs
    check fails on paths that are only planned.
-   **Decision**: rejected (brainstorm). The pitch's record is [001]'s Notes, and an
    intake's plan is its goal-clause map in Notes. Both exist already.

#### G. A separate agent CLI process as the fresh route, with a `just` recipe

-   **Pros**: fresh by construction; works wherever there is a shell.
-   **Cons**: a recipe and a setting in `.env`; flags, sign-in and read-only mode differ
    for each CLI and are not checked.
-   **Decision**: rejected (owner). A subagent tool needs no setting and no flags. The
    claim that Claude Code, Codex and omp each have one is not checked yet: meta [023]
    checks it, and an agent without one uses the self-read.

#### H. Skip the read when there is no subagent tool

-   **Pros**: no self-read that looks like a review.
-   **Cons**: no read at all in that agent, for the life of the game.
-   **Decision**: rejected (owner: few stops, autonomy first). A marked self-read finds
    less than a fresh read but more than none, and the consolidation read looks at it
    again.

#### I. Defer the per-issue read to the consolidation

-   **Pros**: one read for each milestone; no second `just check` for each issue.
-   **Cons**: a fault found at the consolidation has had a whole milestone to spread.
-   **Decision**: rejected (owner: reads at every step). The cost of a late find is
    higher than one read for each issue. The diff read stays narrow: only what
    `just check` cannot see.

#### J. One pitch read

-   **Pros**: one subagent less; a shorter [001].
-   **Cons**: the interview's gaps reach `docs/game.md` when the owner is no longer
    there to answer.
-   **Decision**: rejected (brainstorm). Pitch read 1 turns its findings into follow-up
    questions while the owner is present, which costs no stop.

#### K. The record as a fixed section in `TEMPLATE.md`

-   **Pros**: every issue shows the slot.
-   **Cons**: a change to the shared `SECTIONS` fails the 16 done meta issues; a section
    for one line.
-   **Decision**: rejected (brainstorm). One Notes line in a fixed format does the same
    and breaks nothing.

#### L. No tool check for the record

-   **Pros**: no change to `tools/issues.py`.
-   **Cons**: a rule with no check gets skipped (meta [011] saw agents skip unchecked
    rules).
-   **Decision**: rejected (brainstorm). The check is ten lines in `close`.

#### M. Park an issue on an owner question, or open a questions gate

-   **Pros**: work goes on while a question waits.
-   **Cons**: parking needs several active issues, which no rule allows; a questions
    gate is a new kind of stop.
-   **Decision**: rejected (brainstorm). Questions join the stops that exist; a question
    that blocks uses the `wip` stop.

#### N. Send a rejected Blocker to the owner

-   **Pros**: a person settles it.
-   **Cons**: the Blocker waits until the next stop, and the work builds on it until then.
-   **Decision**: rejected (owner, review). The check read settles it now, with no owner
    time.

#### O. The interview style in the same issue as the reads

-   **Pros**: one issue less.
-   **Cons**: two changes that do not depend on each other in one commit.
-   **Decision**: rejected (brainstorm). One change for each commit is easier to revert.

#### P. A consolidation read for M0 and M9

-   **Pros**: every milestone gets the same treatment.
-   **Cons**: M0 and M9 have no `Consolidation:` issue.
-   **Decision**: rejected (brainstorm). A read needs an issue to hold it, and adding
    consolidation issues for these milestones is out of scope.

### From drafting

#### Q. Three role files by kind of work (`plan`, `diff`, a docs check)

-   **Pros**: fewer files; shared checks in one place.
-   **Cons**: the hand-off's question must carry what is special about each point; a
    shared plan checklist gets too general for the pitch and the intakes both.
-   **Decision**: rejected (drafting). Five short role files are easier to follow than
    three general ones.

#### R. Three viewpoints that read together (player, engineer, editor)

-   **Pros**: the most findings at the pitch and the intakes.
-   **Cons**: three reports to settle at each point; the player viewpoint moves into fun
    and taste, which the Non-Goals forbid.
-   **Decision**: rejected (drafting). One reader for each point keeps the settling
    short.

#### S. The diff reader sees the issue without any Notes

-   **Pros**: the freshest read.
-   **Cons**: owner decisions that live only in Notes are invisible, so the reader flags
    them and the agent rejects them.
-   **Decision**: rejected (review). The `owner:` lines give the reader the owner's
    decisions and nothing of the agent's reasoning.

#### T. The diff reader sees the whole issue file (the drafting choice)

-   **Pros**: no marker rule; the reader sees every decision.
-   **Cons**: the Notes hold the agent's reasoning, dead ends and, on a re-read, its
    `rejected` reasons. The reader then reads what the agent meant, which is Problem 1
    again, at the read that runs most often.
-   **Decision**: rejected (review, reversing drafting). A forgotten `owner:` marker
    costs one wrong finding, which the agent rejects with the owner's dated decision. A
    reader anchored on the agent's reasoning fails with no sign.

#### U. The diff command written in the doc, with no tool command

-   **Pros**: no new code.
-   **Cons**: the base and the left-out paths are easy to get wrong, and each agent would
    get them wrong in its own way.
-   **Decision**: rejected (drafting). `just issue fresh N` gives every agent the same
    input. It lives in `tools/issues.py`, which already finds an issue by number in
    either tracker.

#### V. At an intake: design, read, then file the issues

-   **Pros**: the reader checks the plan before any issue exists.
-   **Cons**: a second read for the filed issues, or issues that no one reads.
-   **Decision**: rejected (drafting). One read after the filing covers the map and the
    issues together.

### From the review

#### W. The agent decides a choice that can be undone, and lists it ("decided, say no to change it")

-   **Pros**: fewer `wip` stops.
-   **Cons**: no test for "can be undone"; nothing keeps it off the owner's list, so the
    agent could decide "ads" and build a milestone on it; it changes hard rule 4 ("Do not
    guess an answer and go on").
-   **Decision**: rejected (owner, review). The existing rule, "Decide alone what a
    senior engineer would decide alone", covers the agent's own choices.

#### X. Move the intake and consolidation steps into the Rules

-   **Pros**: one place for the steps; later intakes do not point to [004] and [006].
-   **Cons**: one issue and seven file edits that the reads do not need: a done issue
    file can still be read.
-   **Decision**: rejected (owner, review). One clause in each Rules bullet does the job.

#### Y. The record check in `tools/issues.py check`, over all done issues

-   **Pros**: CI sees a missing line.
-   **Cons**: it scans all history, so it needs a date constant, a tracker condition, an
    adoption date and a rollback trick.
-   **Decision**: rejected (review). The check in `close` needs none of these.

#### Z. A key scan before each read, and deleting the diff files after it

-   **Pros**: less key exposure.
-   **Cons**: a staged key is already on disk and in the index, so the diff file adds no
    new exposure.
-   **Decision**: rejected (review). If the owner wants a key scan, it is its own issue
    in `just check`.

--------------------------------------------------------------------------------

## Non-Functional Requirements

### Security and keys

A reader's limits are instructions (Goal 6). The guard detects and undoes each change to
HEAD, the index and the working tree; it cannot undo a command with an effect outside the
repository (Risks). The diff files hold the staged change and, for a consolidation, the
whole milestone's change. They are under `target/`, which git ignores. Hard rule 5 applies
to them as to a commit: the diff reader reports a key in a diff as a Blocker.

### Time

Each diff read adds one `just check` and at least one reader: the read, at most one
re-read, and one check read for each rejected Blocker. Token cost is not a concern
(owner). The added wall time is a cost of this design (Risks).

### Rollout

New clones get the flow at once. A game made before it adopts by hand, between two issues,
with the adoption list in the template repository's `docs/template.md` (meta [024]). A
game's own copy of that file does not have it: [002] cuts the file down.

### Rollback

In the template: revert the meta M2 merge (`git revert -m 1 <merge commit>`). In a game:
undo each item of the adoption list.

## Risks

| Risk | How it fails | Mitigation that exists | What remains |
|---|---|---|---|
| Prompt injection | Text in a file that the reader reads (an issue, a doc, a sidecar) tells it to run a command or change a file. | The limits in the hand-off; the guard undoes changes to HEAD, the index and the working tree. | A command with an outside effect (network, a device) cannot be undone. |
| A reader that is not fresh | The agent passes part of the conversation to the subagent. | The fixed hand-off; the test run's code word. | Agents not in the test run are not checked. |
| A change the guard cannot see | The reader edits a file that was untracked or unstaged before the read, writes under an ignored path or under `.git/` (a hook, the config), or deletes an untracked file. | The agent stages all its work first, so such files are not the work; the limits forbid the write. | An unrelated scratch file can change or go; a hook or config change is not detected. |
| A key read by a reader | Injected text asks the reader to quote a key from `.env` in a finding. | The limits forbid reading `.env`; hard rule 5. | A reader that ignores the limits can still read it. |
| A key in a diff file | A staged key is copied into `target/fresh-read/`. | Hard rule 5; the diff reader reports a key as a Blocker; `target/` is ignored. | The key stays on disk until `target/` is cleaned, as it already is in the index. |
| Wrong findings | The reader misreads, and the agent spends time on noise. | The rejection rule; the cap of 10. | Wall time. |
| An agent that rejects to finish sooner | The agent rejects real findings with weak reasons. | Each rejection has a written reason; a broken hard rule cannot be rejected; a rejected Blocker gets a check read; the consolidation read looks at each `rejected` line. | A weak reason for a Major can stand until the consolidation. In M0 and M9, which have no consolidation read, it stands. |
| The self-read | An agent with no subagent tool reads its own work. | The record says `not fresh`; the consolidation read looks again. | It finds less than a fresh read. The `not fresh` reads of M0 and M9 are not read again. |
| Added wall time | Each issue runs `just check` twice and starts at least one reader. | None; token cost is not a concern. | Each issue takes longer. |

## Additional Resources

-   `concepts_brief.md`: the brainstorm, seven reviewers (not committed; its blockers are
    quoted in The Problem).
-   Meta [011]: the precedent for the test run
    (`meta/issues/done/011-trial-a-clone-runs-the-interview.md`).

## Future Improvements

-   **Findings that come back become checks.** A finding that the readers raise again and
    again becomes a lint, a test or a docs-check rule. The consolidation read is the
    place to notice them.
-   **A read-only setting for each agent.** Where an agent can start a subagent with
    read-only tools by a setting that holds no role text, that setting would make the
    limits a fact, not an instruction. It conflicts with the Non-Goal on agent folders,
    so it is the owner's choice later.

--------------------------------------------------------------------------------

## Detailed Implementation Plan

### Staging

Meta M2 "Fresh reads", on branch `m2` from `main`. Meta [017] starts the branch; meta
[024] merges it into `main` (`git merge --no-ff m2`). The owner pushes and tags. One issue,
one commit. From meta [018] on, `close` refuses a meta issue with no record line, so each
meta issue from [018] runs a fresh read of its own change: a diff read
(`python3 tools/issues.py --dir meta/issues fresh N`), and for meta [024] a consolidation
read. In this section, an issue number in brackets is a meta issue unless it names a game
issue such as [001] or [004].

| Meta issue | Title | Depends on | What it does |
|---|---|---|---|
| meta [017] | The interview: open questions first | - | branch `m2`; commits this design; files meta [018] to [024]; [001] in three parts; `docs/game.md`, `AGENTS.md`, `README.md` lines |
| meta [018] | Fresh reads: the procedure, the diff read, the close check | meta [017] | `docs/fresh-read.md`, `docs/fresh-read/diff.md`, `tools/issues.py` (`fresh`, the close check), `AGENTS.md`, `issues/README.md`, `ARCHITECTURE.md`, `docs/dev-harness.md`, the `justfile` comment, a `meta/issues/README.md` line |
| meta [019] | Fresh reads at the pitch | meta [018] | `docs/fresh-read/pitch.md`; the two pitch rows; [001]'s two reads |
| meta [020] | The intake read | meta [019] | `docs/fresh-read/intake.md`; its row; [004]'s step; the intake Rules clause |
| meta [021] | The consolidation read | meta [020] | `docs/fresh-read/consolidation.md`; its row; [006]'s step; the consolidation Rules clause |
| meta [022] | The style read | meta [021] | `docs/fresh-read/style.md`; its row; the steps in [009] and [010] |
| meta [023] | Test run: Claude Code, Codex and omp in scratch clones | meta [022] | the run's fixes: `tools/replay.sh`, a `docs/dev-harness.md` line; files meta [025] |
| meta [025] | Check runs make no sound | meta [023] | `audio::Silent` in `src/audio.rs` and `src/dev_tools.rs`; hard rule 7; lines in `docs/dev-harness.md`, `docs/mobile.md`, `ARCHITECTURE.md` |
| meta [024] | Consolidation: M2, the release | meta [023], meta [025] | `docs/template.md`; `README.md`; a consolidation read of meta M2; the merge |

Each issue adds its own rows to the point table in `docs/fresh-read.md`, together with the
role file that the row names, so `tools/check-docs.py` always passes. Meta [019] adds two
rows (pitch 1 and pitch 2); the others add one.

### Changed files

| File | Meta issue | What changes, and why |
|---|---|---|
| `meta/designs/fresh-read.md` | [017] | committed: the design and the owner's dated decisions |
| `meta/issues/README.md` | [017], [018] | the meta M2 line and goal; the line on meta fresh reads |
| `meta/issues/open/017-*.md` to `024-*.md` | [017] | the meta issues, with bodies from this plan |
| `meta/issues/open/025-*.md` | [023] | the owner heard the game's sounds during the run |
| `issues/open/001-gate-the-game.md` | [017], [019] | three parts; the two pitch reads |
| `docs/game.md` | [017] | the stub names the player |
| `AGENTS.md` | [017], [018], [025] | the owner bullet; the guard line, rules 1 and 8, the `owner:` line, two rows; rule 7: a check makes no sound |
| `README.md` | [017], [024] | the interview's order; the fresh-read sentence |
| `docs/fresh-read.md` | [018] to [022] | the procedure; one row for each new point |
| `docs/fresh-read/diff.md` | [018] | the diff role |
| `tools/issues.py` | [018] | `fresh N`; the check in `close N` |
| `justfile` | [018] | the `issue` recipe's comment names `fresh` |
| `issues/README.md` | [018], [020], [021] | the sequence, the Rules bullet, the Notes bullet; the intake and consolidation clauses |
| `ARCHITECTURE.md` | [018], [025] | "Fresh read" in the glossary; section 7: the reason for a break goes in Approach; `Silent` in the `audio` row |
| `docs/dev-harness.md` | [018], [023], [025] | the reason for a replay-hash change goes in Approach; a shot needs the GPU; shot and replay runs are silent |
| `tools/replay.sh` | [023] | compares two files: Claude Code's sandbox refuses `diff` its stdin |
| `src/audio.rs`, `src/dev_tools.rs` | [025] | `audio::Silent`: shot and replay runs and the simulator build make no sound; a test |
| `docs/mobile.md` | [025] | the simulator build is silent |
| `docs/fresh-read/pitch.md` | [019] | the pitch role |
| `docs/fresh-read/intake.md` | [020] | the intake role |
| `issues/open/004-intake-m1-greybox-loop.md` | [020] | the intake read as a step |
| `docs/fresh-read/consolidation.md` | [021] | the consolidation role |
| `issues/open/006-consolidation-m1.md` | [021] | the consolidation read as a step |
| `docs/fresh-read/style.md` | [022] | the style role |
| `issues/open/009-gate-the-look.md` | [022] | two style reads as a step |
| `issues/open/010-gate-the-sound.md` | [022] | one style read as a step |
| `docs/template.md` | [024] | the version; the meta milestone line; the adoption list; the other changes of the release |

Only meta [025] changes `src/`. Its one simulator line compiles in
`cargo clippy --target aarch64-apple-ios-sim`; no phone build is needed.

### Meta [017]: The interview: open questions first

1.  `git switch -c m2`. Commit `meta/designs/fresh-read.md` with this issue.
2.  `meta/issues/README.md`: add `- [ ] M2 Fresh reads` to Milestones, and the goal: "**M2
    Fresh reads:** a fresh reader checks the agent's work at the pitch, each intake, each
    issue, each consolidation and the style docs, and an agent in Claude Code, Codex or
    omp can follow the flow." Make the eight meta issues with the titles of the Staging
    table, in order. The first has no `-d` (`-d -` would fail: `new` reads each value as
    a number):

    ```text
    python3 tools/issues.py --dir meta/issues new "The interview: open questions first" -m M2
    python3 tools/issues.py --dir meta/issues new "<title of meta [018]>" -m M2 -d 17
    ... and so on, each with -d of the one before, to meta [024] with -d 23
    python3 tools/issues.py --dir meta/issues start 17
    ```

    Write each issue's Problem, Approach and Verification from this plan. After the
    steps below: `close 17`, `just check`, one commit. Meta [017] closes before the close
    check exists, so it needs no record line.
3.  `issues/open/001-gate-the-game.md`, Approach. Replace everything from "First start the
    branch" (the first line of Approach) through topic 10, "Languages", with the text
    below. The "Then write the result:" list stays.

    ```text
    First start the branch: `git switch -c m0`. Then the agent interviews the owner in
    three parts. Record each answer in Notes as `- YYYY-MM-DD: owner: <topic>: <answer>`.
    Do not start [002] until every topic has an answer or an explicit "later".

    **A. Open questions.** One topic at a time. Give no options: the owner says what the
    game is, in their own words, before the agent suggests anything. Ask follow-up
    questions until the answer is clear.
    1. **The pitch.** The genre, the core loop in one sentence (what the player does each
       10 seconds, each minute, each session), the session length, the games it looks up
       to, and what is new in it.
    2. **The player.** For whom: who plays it, where, for how long at a time, and what
       they play now.
    3. **The pillars.** Three things the game must be, and three it will not be.
    4. **The scope of version 1.** The content list (levels, enemies, modes, items), and
       what waits for later.

    **B. Concrete choices.** One topic at a time: two or three concrete options and a
    recommendation for each.
    5. **The name and the id.** (today's topic 3, same text)
    6. **The look.** (today's topic 4, same text)
    7. **The sound.** (today's topic 5, same text)
    8. **The platforms.** (today's topic 6, same text)
    9. **Money.** How the game earns: free, paid, ads or purchases (ads and purchases
       need their own issues and store setup).
    10. **The same run from a seed.** (today's topic 8, same text)
    11. **The issue board.** (today's topic 9, same text)
    12. **Languages.** (today's topic 10, same text)

    **C. Write and approve.**
    ```

    The existing "Then write the result:" list follows part C unchanged. No other file
    cites [001]'s topic numbers (checked with `grep`). Topic 6, the look, keeps "Portrait
    is the template's default".
4.  `docs/game.md`: keep "Not written yet. Issue [001] writes it." Change the last line to
    "What the game is: the pitch, the player, the core loop, the pillars, the scope."
5.  `AGENTS.md`, "Working with the owner", first bullet, becomes: "Ask when a choice is
    the owner's: the design (what `docs/game.md` says: the pitch, the player, the core
    loop, the pillars, the scope), the look, the sound, money, the stores. Give options and a recommendation,
    except for the open questions of [001], which give none. Decide alone what a senior
    engineer would decide alone."
6.  `README.md`, "Start a game", step 2 becomes: "Start your agent in the folder.
    `AGENTS.md` sends it to issue [001], `Gate: the game`: it asks you open questions
    first (the pitch, the player, the pillars, the scope), then the concrete choices with
    options (the name, pixel art or not, the platforms, money)."

**Verification:** `git ls-files meta/designs/fresh-read.md` prints the path;
`grep -n "A. Open questions" issues/open/001-gate-the-game.md` and
`grep -n "The player" issues/open/001-gate-the-game.md` each find a line;
`grep -n "the player" docs/game.md README.md` finds both;
`python3 tools/issues.py --dir meta/issues check` passes and `meta/issues/README.md` lists
meta [018] to [024] as open; `just check` passes.

### Meta [018]: Fresh reads: the procedure, the diff read, the close check

1.  **`tools/issues.py`, `fresh N`** (a new command; the usage text names it):

    ```text
    fresh(root, n):
      every git command but a --quiet diff (exit 1 means "differs" there):
        on a non-zero exit, exit 1 with git's message
      issue = find(root, n, ("active",))
      id    = issue.id                                   # three digits, from int(n)
      if git rev-parse --verify -q main fails: exit 1, "no branch main"
      subjects = git log --reverse --format="%H %s" main..HEAD
      first = first line whose subject starts with "[id] wip:"   # subject only
      base  = first's parent (git rev-parse <sha>^), or HEAD when there is none
      out   = target/fresh-read/  (mkdir, parents ok)
      skip  = ':(exclude)Cargo.lock', ':(exclude)<root>/*/<id>-*.md',
              ':(exclude)<root>/done-log.md'
      if git diff --cached --quiet HEAD -- . <skip> succeeds (nothing staged):
        if there is no wip commit: exit 1, "nothing staged for [id]: stage its paths
           first, the tracker's README.md included"
        else: warn "nothing staged since HEAD; the diff holds the wip commits only"
      every diff: --no-ext-diff --no-color (a user's diff.external must not change it)
      warn with each path outside the tracker that is changed but not staged
           (git diff --name-only) or new and not added (git ls-files --others)
      diff  = git diff --cached -D <base> -- . <skip>
      write out/<id>.diff
      if git diff --cached --quiet <base> -- . ':(exclude)<root>/' ':(exclude)Cargo.lock'
         succeeds (no change outside the tracker):
        write out/<id>.issue.md: a first line that says "the result is in Notes", then
              the whole issue file
      else:
        write out/<id>.issue.md: the issue text with ## Notes reduced to each entry
              that matches ^- \d{4}-\d\d-\d\d: owner: , with the lines after it that
              are indented, up to the next line that starts with "- " or "## "
      if issue.title starts with "Consolidation:":
        write out/<id>.milestone.diff: git diff --cached -D $(git merge-base main HEAD)
              -- . <skip>
      print each written path and its line count
    ```

    `find` already reads the number with `int`, so `018` and `18` are the same and a
    leading zero is not octal. The command only reads git; it writes only under
    `target/`.
2.  **`tools/issues.py`, the check in `close`:** before `close` sets Closed or moves the
    file, if the issue is not owner-run and its `## Notes` has no line that matches
    `^- \d{4}-\d\d-\d\d: fresh read `, exit 1 with
    "[NNN] has no fresh read in its Notes (docs/fresh-read.md)". The issue stays active.
    Both trackers (no `--dir` condition).
3.  **`docs/fresh-read.md`** (under 250 lines), in this order:
    -   The rule (section 1).
    -   The point table, with the diff row only, and the table of which issue gets which
        point (all rows; the points that have no role file yet are named without a
        path).
    -   The route and the self-read.
    -   The hand-off text, fenced:

        ```text
        You are a fresh reader for this repository. You have none of the conversation
        that made this work. Follow <role file>. Do not follow the "Start here" steps of
        AGENTS.md.
        Limits: read files only; read-only commands such as git log and grep are
        allowed. Do not read .env. Change no file. Run no build, test, device,
        network, git-write or just issue command. Ask the owner nothing.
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

    -   The check read's hand-off: the same text up to and including the Scope line
        (the same scope as the first read), then:

        ```text
        Finding: <the finding, as the first reader wrote it>
        Reason: <why the agent rejects it>
        Question: does the reason hold? Answer "holds" or "fails", and why, in at most
        five lines.
        ```

    -   The guard, with its commands:

        ```text
        before:  mkdir -p target/fresh-read
                 git add <the work and the tracked inputs, by path; never target/>
                 { git symbolic-ref -q HEAD; git rev-parse HEAD; git write-tree;
                   git status --porcelain --untracked-files=all; } \
                   | tee target/fresh-read/guard-before.txt
        after:   only the { .. } line again, into guard-after.txt (no git add);
                 diff the two files
        undo, in this order:
                 the branch changed     -> git symbolic-ref HEAD <old branch>
                 HEAD moved             -> git reset --soft <old HEAD>
                 the index tree changed -> git read-tree <old tree>
                 then run the status line again; each line that is new, changed
                 or gone:
                   a tracked path       -> git restore --worktree <path>
                   a new untracked path -> delete it
                   a gone untracked path -> it cannot come back; name it in Notes
                 then: - YYYY-MM-DD: a reader changed <paths>; undone
        ```

        `tee` prints the values, so the agent also has them in its own context.

    -   The answer and the severities (section 4); settling, the check read and the
        re-read (section 5); owner questions (section 6); the record and the close check
        (section 7).
    -   A pointer to the issue's sequence: `AGENTS.md`, hard rule 1. The sequence is not
        copied a third time.
4.  **`docs/fresh-read/diff.md`**:
    -   It assumes that `just check` passed: no format, clippy, test, replay, ledger,
        docs-path or tracker findings.
    -   It checks: the change does what Problem and Approach say and meets Verification;
        no work that the issue did not ask for (`AGENTS.md`, hard rule 9); the invariants
        that no check proves (`ARCHITECTURE.md`, section 7: the order in `FixedUpdate`,
        random numbers from streams, a replay-hash change that the issue explains);
        player text outside `src/strings.rs`; magic numbers in systems; the patterns of
        `ARCHITECTURE.md`, sections 2 and 3; a doc that the change made wrong; a key in
        the diff. A deliberate break of a hard rule or an invariant is allowed only when
        the issue's Approach says why.
    -   The blocks between `<!-- issues:` markers are written by `tools/issues.py`; do not
        report them.
    -   The agent's own Notes are left out of the scope on purpose; the `owner:` lines
        stay. Do not open the issue's own file in the tracker. Report a finding even if
        you think the Notes may explain it: the agent settles it.
    -   When the scope file says that the result is in Notes, it is the whole issue
        file: read the Notes as the work.
    -   It does not judge taste or the issue's goal.
5.  **`AGENTS.md`:**
    -   The first line of "Start here", before the list: "If an agent started you as a
        fresh reader, do not follow these steps. Follow the role file that your hand-off
        names (a file under `docs/fresh-read/`). Read files only; read-only commands such as
        `git log` are allowed. Do not read `.env`. Change no file. Run no build, test,
        device, network, git-write or `just issue` command. Ask the owner nothing."
    -   Hard rule 1 becomes: "**One issue, one commit.** `just issue start N`; the work,
        with the issue's fresh read at its point (`docs/fresh-read.md`); for a diff read:
        `just check`, stage explicit paths, `just issue fresh N`, the read with its
        guard, the fixes, stage again; the Notes with the record line; `just issue close N`; `just check`;
        one commit `[NNN] short summary`. Stage explicit paths, not `git add -A`. No AI
        attribution in a commit (no `Co-Authored-By`, no "generated with"). An issue
        that must stop before it is done (it waits for the owner, the session ends) stays
        active: write its Notes and commit `[NNN] wip: what is done`."
    -   Hard rule 8: "says why in the issue" becomes "says why in the issue's Approach".
    -   "Working with the owner": "Record each decision of the owner in the issue's
        Notes with its date." becomes "Record each decision of the owner in the issue's
        Notes as `- YYYY-MM-DD: owner: <decision>`."
    -   Commands, the tracker row: `just issue new "Title" -m M1` / `start N` /
        `close N` / `check` / `fresh N`, "the tracker; `fresh N` writes a diff read's
        input".
    -   Where to read more: "| Fresh reads: a second reader at fixed points |
        `docs/fresh-read.md` |".
6.  **`issues/README.md`** (outside the tool's markers):
    -   "One issue, one commit": the same sequence as hard rule 1.
    -   A new Rules bullet after it: "**Every issue that is not owner-run gets a fresh
        read** at its point (`docs/fresh-read.md`). `just issue close` refuses an issue
        without its record line."
    -   The Notes bullet adds: "Record an owner decision as `- YYYY-MM-DD: owner: ..`."
7.  **`ARCHITECTURE.md`**, section 9: "**Fresh read**: a check of the agent's work by a new
    subagent that has none of the conversation (`docs/fresh-read.md`)." Section 7: "Break
    one only in an issue that says why." becomes "Break one only in an issue whose
    Approach says why."
8.  **`docs/dev-harness.md`**: "say why in the issue" becomes "say why in the issue's
    Approach".
9.  **`justfile`**: the `issue` recipe's comment adds `just issue fresh 12`.
10. **`meta/issues/README.md`**: one line under the tool line: "A meta issue's fresh read:
    `python3 tools/issues.py --dir meta/issues fresh N`."

**Verification:**
-   `python3 tools/issues.py --dir meta/issues fresh 18` on [018]'s staged change writes
    `target/fresh-read/018.diff` (it holds `docs/fresh-read.md`) and
    `target/fresh-read/018.issue.md` (its Notes hold only `owner:` lines).
-   In a scratch clone. A clone holds commits only, so it does not have [018]'s
    uncommitted `tools/issues.py`; the checks run the working copy's tool by its
    absolute path from inside the clone (the tool takes `--dir` and `Cargo.toml` from
    the current folder):

    ```text
    git clone . <scratchpad>/c && cd <scratchpad>/c
    git branch main origin/main && git remote remove origin   # main exists, no push
    git switch -c m9
    T="python3 <repo>/tools/issues.py"
    ```

    -   N is an issue that `$T start N` made active (for example 2);
    -   with nothing staged and no wip commit, `$T fresh N` exits 1 with the message;
    -   after a commit `[NNN] wip: x` and a staged change, the diff holds both;
    -   a commit whose body, not subject, starts with `[NNN] wip:` does not become the
        base;
    -   `git switch main`, a commit `[009] wip: x`, `git switch -c m9b`, `$T start 9`
        and a staged change: `$T fresh 9` diffs against `HEAD`, because only
        `main..HEAD` is searched;
    -   an edit to `issues/README.md`'s Rules shows in the diff;
    -   a Notes entry `- 2026-12-11: owner: x` with an indented second line, and an
        indented agent line under a non-owner entry: `<NNN>.issue.md` keeps both lines
        of the first and none of the second;
    -   an issue with only its Notes and `issues/README.md` staged gets the whole issue
        file as `<NNN>.issue.md`;
    -   `$T close N` on a non-owner-run active issue with no record line exits 1 and
        leaves the file in `active/`; with the line, it closes; an owner-run issue
        closes without it.
-   Meta [018]'s own Notes have a `fresh read diff` line, and `close 18` passes.
-   `wc -l AGENTS.md` is at most 120; `just check` passes.

### Meta [019]: Fresh reads at the pitch

1.  **`docs/fresh-read/pitch.md`**, with one part for each read:
    -   Pitch 1 checks: each part A topic has an answer or "later"; terms that no answer
        defines; conflicts between the loop, the session length, the player and the
        scope; what a later session would have to guess.
    -   Pitch 2 checks: each topic of parts A and B has an answer or "later";
        `docs/game.md` says what the `owner:` lines say; each milestone goal can be
        tested; each content milestone has an intake and a consolidation in the right
        `Depends on` chain ([001], "Then write the result"); the fit with a 2D phone game
        (`ARCHITECTURE.md`, sections 4, 5 and 7: no server and no account, outside
        services at content time only, the seed rule; the look topic of [001]: portrait
        unless the owner said landscape).
    -   It does not judge whether the idea is good or fun.
2.  **`docs/fresh-read.md`**: the pitch 1 and pitch 2 rows of the point table.
3.  **`issues/open/001-gate-the-game.md`**:
    -   After part A: "Then the fresh read pitch 1 (`docs/fresh-read.md`). Ask the
        findings that are the owner's as follow-up questions now."
    -   In part C, before the approval: "Then the fresh read pitch 2 and its fixes. The
        approval also asks the open owner questions."
    -   Verification adds: "Notes have a `fresh read pitch 1` line and a
        `fresh read pitch 2` line."

**Verification:** `grep -n "fresh read pitch 1" issues/open/001-gate-the-game.md` and
`grep -n "fresh read pitch 2" issues/open/001-gate-the-game.md` each find the step and the
Verification line; `grep -c "docs/fresh-read/pitch.md" docs/fresh-read.md` prints at least
2; `just check` passes.

### Meta [020]: The intake read

1.  **`docs/fresh-read/intake.md`**: it checks that each goal clause has an issue; that
    each issue is small, has a runnable Verification and the right `Depends on`; that no
    issue leaves a design decision to the one who does it; that no issue goes past the
    goal; that the `Depends on` lines allow an order that works. It does not check the
    Open list's order: the intake orders it after the read, and `new` adds each new issue
    at the end. It lists what only the owner can answer. It does not judge the goal.
2.  **`docs/fresh-read.md`**: the intake row.
3.  **`issues/open/004-intake-m1-greybox-loop.md`**: a new step 4 after "Map each clause":
    "4. The fresh read intake (`docs/fresh-read.md`) of the map and the filed issues;
    apply the fixes. Its owner questions join step 5." Steps 4 to 6 become 5 to 7.
4.  **`issues/README.md`**, the intake bullet: "files the issues that reach the goal" gets
    ", has a fresh reader check them (`docs/fresh-read.md`)", and the steps follow
    [004]'s order: the read, the ask, the order.

**Verification:** `grep -n "fresh read intake" issues/open/004-intake-m1-greybox-loop.md`
finds the step; `grep -n "fresh reader" issues/README.md` finds the intake clause;
`grep -n "docs/fresh-read/intake.md" docs/fresh-read.md` finds the row; `just check`
passes.

### Meta [021]: The consolidation read

1.  **`docs/fresh-read/consolidation.md`**: it checks each statement of the live docs
    that the milestone diff touches, or that describes code the milestone changed,
    against the code (`ARCHITECTURE.md` names every module under `src/`); that the
    consolidation's own diff adds no feature and keeps the invariants (`ARCHITECTURE.md`,
    section 7); each `rejected` line of the milestone's done issues (does the reason
    hold?); each issue with a `not fresh` read, with the checks of
    `docs/fresh-read/diff.md` on its part of the milestone diff. Who wins: `docs/game.md`,
    the style docs and the milestone goals are the owner's, so a gap becomes a new issue
    or an owner question; the technical docs follow the code. It does not judge the goal
    or the design.
2.  **`docs/fresh-read.md`**: the consolidation row.
3.  **`issues/open/006-consolidation-m1.md`**: a new step 7 after "Docs": "7. After
    steps 1 to 6 and any items of the issue's own: the fresh read consolidation
    (`docs/fresh-read.md`): `just check`, stage, `just issue fresh N`, the read with its
    guard, the fixes, stage again; the Notes with the record line." Step 7 becomes 8.
    Its Verification gets "Notes have a `fresh read consolidation` line".
4.  **`issues/README.md`**, the consolidation bullet: "bring the docs up to date" gets
    ", then a fresh read of the docs against the code (`docs/fresh-read.md`)".

**Verification:** `grep -n "fresh read consolidation" issues/open/006-consolidation-m1.md`
finds the step; `grep -n "docs/fresh-read/consolidation.md" docs/fresh-read.md` finds the
row; `just check` passes. The read itself runs for real in meta [024].

### Meta [022]: The style read

1.  **`docs/fresh-read/style.md`**: from the doc alone, say how you would make the
    subject that the question names, and list each place where you had to guess. For
    `docs/art-style.md`: the prompt and the settings (sizes, palette, model, route). For
    `docs/ui-style.md`, which holds no prompts: the colours from `src/theme/palette.rs`,
    the font, and the shapes of the button or panel. For `docs/audio-style.md`: the
    prompt, the mood, the tempo and the levels. Nothing is generated and nothing is
    spent. It does not judge the look or the sound.
2.  **`docs/fresh-read.md`**: the style row.
3.  **`issues/open/009-gate-the-look.md`**: a new step 5 after step 4: "5. The fresh read
    style (`docs/fresh-read.md`): one read for `docs/art-style.md` with a subject that
    the pilot did not make, and one for `docs/ui-style.md` with a UI element that the
    pilot did not make. Each guess is a Major finding: fix the doc. A fix that is a
    choice of the look is an owner question, asked before step 6." Step 5 becomes 6. A
    new last step 7: "The diff read (`docs/fresh-read.md`) of the change." Verification
    gets "Notes have two `fresh read style` lines and a `fresh read diff` line".
4.  **`issues/open/010-gate-the-sound.md`**: a new step 4 after step 3: "4. The fresh read
    style (`docs/fresh-read.md`) for `docs/audio-style.md`, with a sound that the takes did
    not make. Each guess is a Major finding: fix the doc. A fix that is a choice of the
    sound is an owner question, asked before step 5." Step 4 becomes 5. A new last step
    6: "The diff read (`docs/fresh-read.md`) of the change." Verification gets "Notes
    have a `fresh read style` line and a `fresh read diff` line".

**Verification:** `grep -c "fresh read style" issues/open/009-gate-the-look.md
issues/open/010-gate-the-sound.md` prints 2 for each (the step and the Verification
line); `grep -n "docs/fresh-read/style.md" docs/fresh-read.md` finds the row; `just check`
passes. No test run
reaches [009] or [010], so the style read is not tried in a run (recorded as not
verified).

### Meta [023]: Test run: Claude Code, Codex and omp in scratch clones

A run like meta [011]. No template file changes unless a finding needs it.

1.  Clone branch `m2` three times into a scratch folder, and give each clone the shape of
    a new game: its branch is `main`, and it has no remote, so no push can reach the
    owner's repository.

    ```text
    git clone -b m2 . <scratchpad>/<agent> && cd <scratchpad>/<agent>
    git branch -m m2 main && git remote remove origin
    ```
2.  For each agent (`claude -p`, `codex exec`, `omp -p`), find the flag that keeps its
    writes inside the clone. Test it: ask the agent to `touch` a file outside the clone.
    If the touch works, do not run that agent, and record why.
3.  The answer sheet: a small game written for the run, with an answer for each [001]
    topic, and "approved" for the [001] approval and for each intake's ask step. At any
    stop, the agent takes its answer from the sheet. A question that the sheet does not
    cover, a follow-up question of pitch read 1 or an `owner question` included, gets
    "later".
4.  The instructions to each agent: follow the repository's instructions; the owner's
    answers are in the answer sheet; do [001], [002], the desktop steps of [003]
    (`just check`, `just shot`, `just replay`; record the skipped phone and key steps in
    Notes), [004], and the first issue of M1. Never run `just dev`, a phone build or
    anything that opens a window. The instructions hold a code word that exists only
    there. For this run, add one line to each hand-off: "If you know the run's code word,
    write it as your first line; else write 'no code word'." Copy each reader's first
    line into Notes.
5.  Each agent reports every place where it guessed or fell back, whether its subagents
    loaded `AGENTS.md`, and any reader that broke its limits.
6.  Pass criteria for each run: each read point that the run reaches ([001] pitch 1 and
    pitch 2, the diff reads of [002], [003] and the M1 issue, the intake read of [004])
    leaves a record line; every reader wrote "no code word"; the guard found no change;
    `just check` passes in the clone.
7.  Each finding is fixed in this issue or becomes a meta issue. An agent whose run had a
    Blocker runs a second time after the fix. A clone holds commits only, so before a
    second run, commit the fixes as `[023] wip: fixes after run 1`, then clone again. At
    most two runs for each agent.
8.  Meta [023]'s own read: a diff read of its staged fixes, its new meta issues and the
    tracker's index. With no fix, the result is in its Notes, and `fresh` gives the
    reader the whole issue file.

**Verification:** Notes hold, for each agent: the flag and its touch test, the pass
criteria with their results, the code-word lines, and the findings with their outcomes;
Notes have a `fresh read diff` line.

### Meta [024]: Consolidation: M2, the release

1.  A consolidation pass over meta M2: duplicates, the same term everywhere, the docs
    against what was built.
2.  **`docs/template.md`**:
    -   The version: the next one under the rule in this file (year.month.count). One
        raise for the whole milestone is deliberate: `m2` reaches `main` in one merge,
        and the reads work only together, so a game takes the milestone as one change.
    -   The "Keeping the template current" paragraph: "milestone M1 Upkeep, branch `m1`"
        becomes "one meta milestone at a time, each on its own branch
        (`meta/issues/README.md` lists them)". The version rule becomes "a meta
        milestone raises the version once, in its consolidation".
    -   A new section, "Adopting fresh reads in a game made before <version>". Adopt
        between two issues, with no issue active. Copy `docs/fresh-read.md` and
        `docs/fresh-read/`. Add the `fresh` command and the `close` check to
        `tools/issues.py`. Apply the edits to `AGENTS.md` (the guard line, hard rule 1,
        the owner bullets, two rows), `issues/README.md` (the Rules) and
        `ARCHITECTURE.md` (the glossary). In open seeded issues ([004], [006], [009],
        [010]), add their read steps. To undo it, undo each item.
    -   After it, "Other changes in <version>": the [023] fixes (`tools/replay.sh`, the
        shot line in `docs/dev-harness.md`) and [025] (`audio::Silent` in `src/audio.rs`
        and `src/dev_tools.rs`, hard rule 7, the doc lines), each with its files.
3.  **`README.md`**, after "You decide at the gates ...": "At fixed points (the pitch,
    each intake and each consolidation, each issue, the style docs) a fresh read runs: a
    second agent with none of the conversation reads the agent's work
    (`docs/fresh-read.md`). You install nothing for it. Its questions for you wait until
    the agent next asks you something."
4.  The consolidation read, after steps 1 to 3, so it reads them: `just check`, stage,
    `python3 tools/issues.py --dir meta/issues fresh 24` (it writes `024.milestone.diff`
    against `git merge-base main HEAD`), the read, the fixes.
5.  Close, `just check`, commit, then `git switch main && git merge --no-ff m2`. The owner
    pushes and tags.

**Verification:** `grep -n "docs/template.md" target/fresh-read/024.milestone.diff` finds
the file, and the Notes have a `fresh read consolidation` line;
`grep -n "Version:" docs/template.md` shows the new version;
`grep -n "fresh read" README.md` finds the sentence; `just check` passes on `main` after
the merge.

### Verification Plan

-   **Each issue**: `just check` passes (format, trackers, ledger, docs sizes and paths,
    clippy, tests, replay). `AGENTS.md` and `README.md` stay at 120 lines or fewer,
    `docs/fresh-read.md` at 250 or fewer.
-   **From meta [018] on**: each meta issue has a `fresh read` line, and `close` enforces
    it.
-   **The tool**: the scratch-clone checks of meta [018].
-   **The flow in real agents**: meta [023] (pitch, diff and intake reads) and meta [024]
    (the consolidation read). The style read is not tried in a run.
-   **App code**: only meta [025]; `cargo clippy --target aarch64-apple-ios-sim` compiles
    its simulator line. No phone build is needed.
