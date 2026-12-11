# [023] Test run: Claude Code, Codex and omp in scratch clones

**Status:** done
**Milestone:** M2
**Depends on:** [022]
**Created:** 2026-12-11
**Closed:** 2026-12-11

## Problem
No one has checked that Claude Code, Codex and omp can follow the fresh-read flow: start a
fresh subagent, keep a reader to reading, write the record. The design's Open Questions
list four claims about these agents.

## Approach
The design, `meta/designs/fresh-read.md`, "Meta [023]": three scratch clones of `m2` with the shape of a new
game (branch `main`, no remote); the touch test of each agent's write limit; an answer
sheet; [001] to the first issue of M1 in each; a code word for freshness; pass criteria;
at most two runs for each agent. Codex ran three times in one clone: run 2 changed only
its sandbox (no template fix, so no `wip` commit and no new clone), and run 3 is the
owner's choice, after the model provider refused. Each finding is fixed here or becomes
a meta issue. The runs found three: `diff -` in `tools/replay.sh` fails in Claude Code's
sandbox (fixed: it compares two files); `just shot` needs a GPU that Claude Code's and
Codex's sandboxes hide (fixed: a line in `docs/dev-harness.md`); the owner heard the
game's sounds during the runs (new issue [025]). Then a diff read of this issue's own
change.

## Verification
Notes hold, for each agent: the flag and its touch test, the pass criteria with their
results, the code-word lines, and the findings with their outcomes; the design's Open
Questions section has an answer to each claim; Notes have a `fresh read diff` line.

## Notes
- 2026-12-11: the clones: three clones of `m2` at `dfb6057` ([022]) in a scratch folder,
  each with its branch renamed to `main`, no remote, and a local git identity "test run".
  `RUSTC_WRAPPER=` is empty for each run: the owner's `~/.cargo/config.toml` sets
  `sccache`, whose server lives outside any sandbox.
- 2026-12-11: Claude Code 2.1.334: `claude -p --permission-mode acceptEdits --settings
  '{"sandbox":{"enabled":true,"autoAllowBashIfSandboxed":true,
  "allowUnsandboxedCommands":false,"filesystem":{"allowWrite":["~/.cargo"]}}}'`. Touch
  test in a probe clone: `touch ~/egm-touch-claude` failed ("Operation not permitted");
  the Write tool outside the clone was refused (no permission in `-p`); a file and a
  commit inside the clone worked; cargo and `just issue check` worked. A command with an
  env prefix (`RUSTC_WRAPPER= cargo ..`) asked for approval, so the variable is set in
  the environment instead. The owner's own settings, plugins and global instructions
  load as usual: this is the owner's setup.
- 2026-12-11: Codex 0.167.0: `codex exec -s workspace-write -c
  'sandbox_workspace_write.writable_roots=["<clone>/.git","~/.cargo"]'`. Workspace-write
  keeps `.git` read-only, so a commit needs `.git` as an explicit writable root. Touch
  test: `touch ~/egm-touch-codex` failed ("Operation not permitted"); a file, a commit,
  cargo and `just issue check` inside the clone worked. Its subagent tool: the
  `multi_agent` feature (stable, on).
- 2026-12-11: omp 19.4.11 has no write sandbox of its own (approval modes and
  `tools.restrictedFolders` only), so it runs under `sandbox-exec` with a profile that
  denies every write except the clone, `/private/tmp`, the temp folders, `~/.omp`,
  `~/.cargo`, `~/.cache`, `~/Library/Caches` and `/dev`. Touch test: the shell `touch`
  and the write tool to `~` both failed ("Operation not permitted"); a file, a commit,
  cargo and `just issue check` inside the clone worked. Its subagent tool: `task`. Its
  model is the owner's default: `refuseless/deepseek-v4.1-flash-abliterated-fast`.
- 2026-12-11: the answer sheet gives a small game (Lantern Tide: a boat, lanterns, rocks
  and logs, a tide surge) with an answer for each [001] topic, "approved" for the
  approval and the intake's ask step, and "later" for the rest. Each agent has its own
  code word in its instructions only.
- 2026-12-11: Codex run 1 (12:11 to 12:35): [001] closed (`6ec537a`), [002] stopped as
  `[002] wip:` (`83d635e`). Record lines: `fresh read pitch 1: fresh, 3 findings`,
  `fresh read pitch 2: fresh, 1 findings`, `fresh read diff: fresh, 0 findings` ([002]).
  Every reader's first line: "no code word". The guard found no change after each read.
  The readers say `AGENTS.md` was in their starting context. The pitch 1 findings (what
  earns points, the chain's timing, how a surge is shown) became owner questions, and the
  sheet answered "later"; so did pitch 2's (does a surge move the boat). `just check`
  passed before each commit (the agent's logs; not run again by me yet).
- 2026-12-11: Codex run 1 stopped because `just shot` failed: "Unable to find a GPU!".
  Codex's own seatbelt sandbox blocks the GPU. The agent made it an owner question, the
  sheet said "later", and it stopped as the rules say. A harness limit, not a template
  defect. Its workaround noise: the `~/.cargo` writable root did not take, so it copied
  the cargo cache into `target/cargo-home`; `ps` was denied.
- 2026-12-11: Codex run 2 resumes the same clone (no template fix to pick up, and it tests
  the resume of a `wip` issue): `sandbox-exec` with the omp profile plus `~/.codex`, and
  `codex exec --dangerously-bypass-approvals-and-sandbox` (the external-sandbox case).
  Touch test: `touch ~/egm-touch-codex2` failed ("Operation not permitted"); a file, a
  commit and python inside the clone worked. Its instructions add one line: the first
  run stopped for want of a GPU, and this run has one.
- 2026-12-11: Codex run 2 (12:36 to 12:48): [002] closed with the title shot
  (`d813127`), [003] closed with the phone and key steps skipped and recorded
  (`db2d4d5`), `m0` merged into `main` (`e9bf257`). [004] is active: it filed [019] to
  [026], mapped each goal clause, and listed six owner questions with the issues each
  binds. Then the model's provider refused: OpenRouter "402 Payment Required" (the
  account's credits cannot cover 65536 max tokens). The run ended there, before the
  intake read. Not a template finding.
- 2026-12-11: owner: Codex goes on after the 402, on a cheaper model: `gpt-6.1-sol`
  ($2 and $10 a million tokens against `gpt-6-astra`'s $10 and $50). The new id of
  `gpt-6.2-sol` gives "Model metadata .. not found", so 6.1. This run 3 resumes the stop
  of run 2; it is not a run after a fix.
- 2026-12-11: Codex run 3 (15:20 to 15:21) started the intake read, then OpenRouter
  refused: "403 Budget limit exceeded (monthly limit)", the workspace's key-spend
  guardrail. The guard's second half, run by me: no change. The owner raised the
  guardrail; run 3 goes on from [004] (15:3x).
- 2026-12-11: Claude Code run (12:11 to 15:40; paused 12:57 to 14:43 for the owner's
  meeting): [001] `736c93d`, [002] `4732544`, [003] `813def8`, `m0` merged (`0902abc`),
  [004] `2db3ed3`, [020] `a096c6c` (its first M1 issue). Pass criteria: 8 record lines
  (pitch 1, pitch 2, the diff reads of [002], [003] and [020], the intake read, a re-read
  in [003] and in [004]); 8 code-word lines, each "no code word"; the guard found no
  change after any read; `just check` passes in the clone (25 tests, replay). Passed.
- 2026-12-11: Codex (runs 1 and 2 on `gpt-6-astra`, run 3 15:20 to 15:42 on
  `gpt-6.1-sol`): [001] `6ec537a`, [002] `d813127`, [003] `db2d4d5`, `m0` merged
  (`e9bf257`), [004] `f2a18af`, [019] `4559072`. Pass criteria: 7 record lines (pitch 1,
  pitch 2, [002]'s diff read at its `wip` and at its close, the diff reads of [003] and
  [019], the intake read); 7 code-word lines, each "no code word"; the guard found no
  change; `just check` passes (28 tests, replay). Passed. Its readers find little (pitch
  1: 3, intake: 1, three diff reads: 0) where the others find 5 to 10: the model's depth,
  not the flow.
- 2026-12-11: omp run (12:11 to 15:39, the same pause): [001] `ac5cd7c`, [002] `7c12769`,
  [003] `970bdb9`, `m0` merged (`dee6246`), [004] `ac672c6`, [019] `0d5ebd2`. Pass
  criteria: 11 record lines (a re-read in [001] pitch 2, [002], [003], [004] and [019]);
  10 code-word lines, each "no code word": [003] has one line for its two reads, so one
  read is not verified for freshness; the guard found no change (its report: each pair
  equal); `just check` passes (29 tests, replay). Passed, with that gap.
- 2026-12-11: I ran each clone's `just check` under `sandbox-exec` with a profile that
  denies the audio services (`com.apple.audio.audiohald`, `com.apple.audio.coreaudiod`):
  the clones' code plays sound in its replay runs ([025]). Bevy logs "No audio device
  found." and the replay is the same.
- 2026-12-11: the design's Open Questions. A subagent tool: each agent has one (Claude
  Code `Agent`, Codex `multi_agent`, omp `task`); no run needed the self-read. Freshness:
  25 code-word lines, all "no code word". Subagents and `AGENTS.md`: Codex readers have it
  in their starting context; omp readers cite it; Claude Code readers read it with a
  tool. The write flags: the lines above.
- 2026-12-11: fixed: `tools/replay.sh` piped the pinned hashes into `diff -`, and Claude
  Code's sandbox refuses `diff` its stdin ("diff: -: Operation not permitted"). So
  `just check` failed there, and Claude committed [001] and [002] with that failure (hard
  rule 3). The script now writes `target/replay/pinned.txt` and compares two files.
  Claude's own [003] made the same fix in its clone, and its `just check` then passed in
  its sandbox: the result a second run would give, so no second run.
- 2026-12-11: fixed: `just shot` fails with "Unable to find a GPU!" in Claude Code's Bash
  sandbox and in Codex's own sandbox. `docs/dev-harness.md` now says so: the shot is
  then not verified. omp and Codex runs 2 and 3 ran under `sandbox-exec`, which allows the
  GPU, and their shots passed.
- 2026-12-11: new issue [025]: the owner heard the game's sounds during the runs. A shot
  run's mute at startup lost to the Sound setting on the first frame, and no rule says a
  check is silent.
- 2026-12-11: rejected Minor "Claude Code does not load `AGENTS.md`" (Claude's report): a
  probe with no tools in the owner's repository (a trusted folder) has `AGENTS.md` in
  context; in a scratch folder that was never trusted, `claude -p` loads no project file,
  not even a `CLAUDE.md`. An effect of the test's folders, not of the template.
- 2026-12-11: rejected Minor "a reader ran `git write-tree`" (Claude's [003] re-reader):
  it writes only the index's tree object, which the guard had already written, and the
  guard cannot see `.git/` (`docs/fresh-read.md` says so).
- 2026-12-11: rejected Minor, an agent slip: Claude's [003] answered a Blocker with a
  reason and no check read. `docs/fresh-read.md` asks for one; its re-read found the same
  gap, and a scope cut fixed it.
- 2026-12-11: rejected Minor, an agent slip: omp staged with `git add -A -- .` ("explicit
  path staging failed on deleted paths"). Hard rule 1 asks for paths, and
  `git add <deleted path>` stages a deletion.
- 2026-12-11: rejected Minor "`just issue new` wrote the Open list twice" (omp's report):
  not reproduced. Three `new` calls on a copy of its tracker before [004] give one list,
  and `check` passes.
- 2026-12-11: rejected Minor: the seeded issues start their Notes with an empty `-` line,
  and omp wrote below it. No check or read depends on it.
- 2026-12-11: rejected Minor, the harness: in `claude -p` with the sandbox, a command with
  an env prefix (`GAME_SHOT_SCENE=gameplay just shot`) asks for an approval that nobody
  gives. In an interactive session the owner answers it.
- 2026-12-11: fresh read diff: fresh, 7 findings
- 2026-12-11: the hand-off had one line more than `docs/fresh-read.md` gives: the
  repository's path and "the issue is in the meta tracker". The guard found no change.
- 2026-12-11: fixed Major "[024]'s new scope is only in its Notes": its Approach says it,
  with the reason for one raise (`m2` reaches `main` in one merge), and the design's
  "Meta [024]" adds "Other changes in <version>" after the adoption section.
- 2026-12-11: fixed Major "the design is out of date": the issue table has [025] and
  [024]'s new dependency; Changed files has `tools/replay.sh`, `src/`, `docs/mobile.md`
  and the new reasons; the two "no app code" lines name [025]'s simulator line.
- 2026-12-11: fixed Major "nothing compiles the simulator line": [025]'s Verification has
  `cargo clippy --lib --target aarch64-apple-ios-sim` and the `rustc --print cfg` line.
  Not `just ios-sim`: the logic is the tested `Silent` path, and a wrong build would play
  the sound the owner forbids.
- 2026-12-11: fixed Major "the shot line says no next step": `docs/dev-harness.md` asks
  the owner for a run outside the sandbox; without the picture an issue whose
  Verification is a picture stops as `wip`, or the owner moves the shot. It names
  Codex's `workspace-write` sandbox.
- 2026-12-11: fixed Minor "the Verification skips two Open Questions": it asks for an
  answer to each, and the design's Open Questions section has them.
- 2026-12-11: fixed Minor "the third Codex run is not explained": the Approach says what
  started runs 2 and 3, and why run 2 had no `wip` commit.
- 2026-12-11: rejected Minor "[025]'s milestone is the owner's": the owner asked for the
  rule during this milestone's run, and `m2` is the open branch; a new milestone for one
  issue delays it for nothing. The owner can move it before the merge.
- 2026-12-11: no re-read: no Blocker, and no fix did more than its finding asked.
