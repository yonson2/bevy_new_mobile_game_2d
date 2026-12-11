# [024] Consolidation: M2, the release

**Status:** done
**Milestone:** M2
**Depends on:** [023], [025]
**Created:** 2026-12-11
**Closed:** 2026-12-11

## Problem
Meta M2 ends: its work needs a pass of its own, the template needs a new version, a game
made before needs a way to adopt the reads, and the branch must reach `main`.

## Approach
The design, `meta/designs/fresh-read.md`, "Meta [024]": a consolidation pass; `docs/template.md` (the
version, the meta milestone line, the adoption section); the `README.md` sentence; then
the consolidation read with `fresh 24`; close; merge `m2` into `main`. The owner pushes
and tags. The one version raise covers the whole milestone, the [023] fixes and [025]
included: `m2` reaches `main` in one merge. `docs/template.md` lists those two and
[017]'s change to [001] under "Other changes in <version>", after the adoption section.

## Verification
`grep -n "docs/template.md" target/fresh-read/024.milestone.diff` finds the file, and the
Notes have a `fresh read consolidation` line; `grep -n "Version:" docs/template.md` shows
the new version; `grep -n "fresh read" README.md` finds the sentence; `just check` passes
on `main` after the merge.

## Notes
- 2026-12-11: the pass over meta M2: the terms (fresh read, re-read, check read, record
  line, the guard, owner question) are the same in `AGENTS.md`, `issues/README.md`,
  `docs/fresh-read.md` and the role files; no duplicate rule outside
  `docs/fresh-read.md`; the sizes hold (`AGENTS.md` 101 lines, `README.md` 92,
  `docs/fresh-read.md` 203). `git diff main..HEAD` outside `meta/` is 23 files.
- 2026-12-11: version 2026.12.3; `docs/template.md` has the meta milestone line, the
  adoption section with six items, and "Other changes in 2026.12.3"; the `README.md`
  sentence.
- 2026-12-11: fresh read consolidation: fresh, 9 findings
- 2026-12-11: fixed Major "the adoption diff names tags that do not exist" (only
  `v2026.11.0` and `v2026.11.1` exist): `git diff v2026.12.3^1 v2026.12.3`, the merge
  and its first parent.
- 2026-12-11: fixed Major "the raise rule says each commit, M2 raises once": a meta
  milestone raises the version once, in its consolidation; the design says so too.
- 2026-12-11: fixed Major "a game past M1 adds no read to its done [004] and [006]":
  item 6 adds their steps open or done.
- 2026-12-11: fixed Minor "[023]'s 'the owner can move it' has no stop": the owner was
  told in the chat at [023]'s commit that [025] sits in M2 and can move before the
  merge; no objection came before this merge.
- 2026-12-11: fixed Minor "[011] and [014] could merge before the read": [006] step 7
  runs after the issue's own items "but the merge".
- 2026-12-11: fixed Minor "'the start and end of each milestone' is wrong for M0 and
  M9": `README.md` and the design say "each intake and each consolidation".
- 2026-12-11: fixed Minor "item 3 names one owner bullet": "the two bullets of 'Working
  with the owner'".
- 2026-12-11: fixed Minor "the Approach says 'those two', the section lists three": the
  Approach names [017]'s change to [001].
- 2026-12-11: rejected Minor "[018]'s re-read kept a warning with no `rejected` line":
  the reader says the reason holds and asks for no change; a done issue's record stays.
- 2026-12-11: no re-read: no Blocker, and no fix did more than its finding asked.
