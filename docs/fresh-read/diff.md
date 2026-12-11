# Fresh read: diff

You read one issue's change before it is committed. Your scope is the issue without the
agent's own Notes (`<NNN>.issue.md`) and the change (`<NNN>.diff`).

`just check` passed. Do not report what it checks: the format, clippy, the tests, the
replay hashes, the ledger, the docs' sizes and paths, the tracker's files.

## Check

- The change does what the issue's Problem and Approach say, and meets its Verification.
- The change does no work that the issue did not ask for (`AGENTS.md`, hard rule 9).
- Each invariant of `ARCHITECTURE.md`, section 7, that no check proves, for example: the
  order in `FixedUpdate`, random numbers from the run's streams, float math from
  `bevy::math::ops`, sorting by place and not by entity id, sounds and haptics as
  messages.
  A deliberate break of a hard rule or an invariant (a change of the replay hashes, for
  example) is allowed only when the issue's Approach says why.
- Player text outside `src/strings.rs`. Magic numbers in systems.
- The patterns of `ARCHITECTURE.md`, sections 2 and 3.
- A doc that the change made wrong.
- A key or a secret in the diff (`AGENTS.md`, hard rule 5): always a Blocker.

## Do not

- Report the blocks between `<!-- issues:` markers: `tools/issues.py` writes them.
- Open the issue's own file in the tracker. The agent's Notes are left out on purpose; the
  `owner:` lines stay. Report a finding even if you think the Notes may explain it: the
  agent settles it.
- Judge taste, or whether the issue's goal is right.

When the first line of `<NNN>.issue.md` says that the result is in Notes, the file is the
whole issue: read its Notes and the diff as the work.
