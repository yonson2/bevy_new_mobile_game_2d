# [032] Consolidation: M4, the release

**Status:** done
**Milestone:** M4
**Depends on:** [031]
**Created:** 2026-12-11
**Closed:** 2026-12-11

## Problem
Meta M4 ends: its work needs a pass of its own, and `README.md` changed outside
`meta/`, so the template gets a new version and `main` a release.

## Approach
1. A consolidation pass over meta M4: the badges against what they show.
2. The release test of `docs/template.md` (`git diff --quiet main HEAD -- . ':!meta'`
   fails); `docs/template.md`, the Version line: 2026.12.5, and a new section "Other changes in 2026.12.5" after
   the 2026.12.4 one: the README badges, which a game drops in [002].
3. The consolidation read (`python3 tools/issues.py --dir meta/issues --base develop
   fresh 32`), its fixes; close; `just check`; commit; merge `m4` into `develop`
   (`--no-ff`).
4. On `develop`: `meta/release.sh`. Then the agent pushes `develop`, `main` and the tag:
   the owner decided it for this release (Notes); hard rule 2 and the meta rule stay for
   later milestones.
5. If the release's `just check` fails, nothing moves and no tag exists: the fix is a
   new meta milestone from `develop`, and it releases 2026.12.5. If CI fails after the
   push, the pushed tag stays: the fix is a new meta milestone, and it releases
   2026.12.6.

## Verification
`git ls-tree -d main meta` prints nothing; `git tag --points-at main` prints
`v2026.12.5`; `git ls-remote origin develop main v2026.12.5` shows the three; `gh run
list --workflow ci.yml --branch main --limit 1` and the same for `develop` show success;
the template badge's SVG title is "template: v2026.12.5" (shields.io caches GitHub's
answer: retry after some minutes).

## Notes
- 2026-12-11: owner: at the end, the agent pushes `develop`, `main` and the tag, as for
  M3.
- 2026-12-11: the pass over meta M4: the four badges show what their alt texts say;
  "badges" means the same in `README.md`, [002] step 5, `docs/template.md` and the M4
  goal; `git diff main HEAD -- . ':!meta'` is `README.md` and [002], so the release test
  fails as it should.
- 2026-12-11: `docs/template.md`: version 2026.12.5 and "Other changes in 2026.12.5"
  after the 2026.12.4 section.
- 2026-12-11: fresh read consolidation: fresh, 4 findings
- 2026-12-11: owner question: the chosen option said "static shields.io badges", and
  [031] built badges that read their values (the tag, the licence, `Cargo.toml`): keep
  them, or fixed text?
- 2026-12-11: owner: self-updating badges: keep what [031] built. (question from [032])
- 2026-12-11: fixed Major "[030]'s 'static' finding was no outcome, and the push would
  come before the owner hears": asked as an owner question before the push; answered
  above. [030]'s line "fixed Major 'static' in the owner line" was in truth this owner
  question; the done record stays.
- 2026-12-11: fixed Minor "the version after a failed release is only in [029] and
  [032]": `docs/template.md` keeps a version that has no tag yet.
- 2026-12-11: fixed Minor "a game made before does not know whether to take the
  badges": "A game made before has no badges: nothing to take."
- 2026-12-11: fixed Minor "the release test does not see a pull request merged after
  the branch started": `docs/template.md` says "before the milestone's branch started".
