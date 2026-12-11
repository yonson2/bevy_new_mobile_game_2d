# [030] Intake: M4 README badges

**Status:** done
**Milestone:** M4
**Depends on:** [029]
**Created:** 2026-12-11
**Closed:** 2026-12-11

## Problem
The template's README does not show whether CI passes, which template version is the
latest, which Bevy it uses, or its licence.

## Approach
1. Branch `m4` from `develop`.
2. The M4 goal in `meta/issues/README.md`; the issues that reach it: [031], [032]; the
   map of each goal clause to its issues.
3. The intake read (`docs/fresh-read.md`, the intake point), its fixes, the owner's
   decisions as `owner:` lines.

## Verification
`git branch --show-current` prints `m4`; `python3 tools/issues.py --dir meta/issues
check` passes; Notes have the map and a `fresh read intake` line.

## Notes
- 2026-12-11: owner: chose "Native CI + shields": "GitHub's own ci.yml status badge,
  plus static shields.io badges for the licence, the latest tag (template version) and
  Bevy. No action, no secret, nothing ships to a game." Not the ci-badges action.
- 2026-12-11: owner: no diagram of the development flow.
- 2026-12-11: owner: at the end, the agent pushes `develop`, `main` and the tag, as for
  M3.
- 2026-12-11: the map. "shows whether CI passes on `main`, the template version, the
  Bevy version and the licence" -> [031] (the badges) and [032] (the release that puts
  them on `main`). "no badge needs a secret" -> [031] (public URLs only). "a game's [002]
  drops them" -> [031] (its edit of [002] step 5).
- 2026-12-11: fresh read intake: fresh, 7 findings
- 2026-12-11: fixed Major "'static' in the owner line, dynamic badges in [031]": the
  owner line quotes the chosen option; "static" was the agent's word in that option, for
  shields.io badges with no workflow step and no secret. A fixed-text "latest tag" badge
  would need a hand edit at each release, so the badges read their values themselves.
  The owner hears this in the report at the end of M4.
- 2026-12-11: fixed Major "a new game shows the badges until [002]": the goal says a
  game's [002] drops them, and [031] names them in [002] step 5.
- 2026-12-11: fixed Minor "the README clause maps to [031] only": and [032].
- 2026-12-11: fixed Minor "the Bevy badge and the CI link have no URL": [031] gives all
  URLs and the alt texts.
- 2026-12-11: fixed Minor "[031] does not check `README.md`": its Verification checks
  the badge line.
- 2026-12-11: fixed Minor "[032]'s checks name no command": `gh run list` and the badge
  title, with a retry for the shields.io cache.
- 2026-12-11: fixed Minor "the version names no file": `docs/template.md`, the Version
  line.
