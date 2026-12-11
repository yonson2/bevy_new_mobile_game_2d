# [031] README badges

**Status:** done
**Milestone:** M4
**Depends on:** [030]
**Created:** 2026-12-11
**Closed:** 2026-12-11

## Problem
A visitor of the template's GitHub page cannot see at a glance whether CI passes on
`main`, the latest template version, the Bevy version or the licence.

## Approach
1. `README.md`, one line of four badges under the title, each image a link
   (`[![alt](image)](target)`):
   - alt `CI`; image
     `https://github.com/yonson2/bevy_new_mobile_game_2d/actions/workflows/ci.yml/badge.svg?branch=main`; target
     `https://github.com/yonson2/bevy_new_mobile_game_2d/actions/workflows/ci.yml?query=branch%3Amain`.
   - alt `Template version`; image
     `https://img.shields.io/github/v/tag/yonson2/bevy_new_mobile_game_2d?sort=semver&label=template`; target
     `https://github.com/yonson2/bevy_new_mobile_game_2d/tags`.
   - alt `Bevy version`; image
     `https://img.shields.io/badge/dynamic/toml?url=https%3A%2F%2Fraw.githubusercontent.com%2Fyonson2%2Fbevy_new_mobile_game_2d%2Fmain%2FCargo.toml&query=%24.dependencies.bevy.version&label=Bevy`;
     target `https://bevyengine.org`.
   - alt `Licence`; image
     `https://img.shields.io/github/license/yonson2/bevy_new_mobile_game_2d?label=licence`; target `LICENSE`.
2. `issues/open/002-make-the-template-yours.md`, step 5: the template's badges go with
   its README.
3. No secret and no workflow step: shields.io and GitHub read the tag, the licence,
   `Cargo.toml` and the CI state themselves.

## Verification
Line 3 of `README.md` holds the four badges, in this order, with these images and
targets; each image URL answers 200 with an SVG whose title is "CI - passing",
"template: v2026.12.4", "Bevy: 0.20.1" and "licence: MIT-0"; [002] step 5 names the
badges; `just check` passes.

## Notes
- 2026-12-11: owner: chose "Native CI + shields": "GitHub's own ci.yml status badge,
  plus static shields.io badges for the licence, the latest tag (template version) and
  Bevy. No action, no secret, nothing ships to a game." Not the ci-badges action.
- 2026-12-11: line 3 of `README.md` has the four badges in order; read back from that
  line, each image answers 200 with the titles "CI - passing", "template: v2026.12.4",
  "Bevy: 0.20.1" and "licence: MIT-0", and the targets are the four of the Approach.
  [002] step 5 says the badges go. `just check` passes.
- 2026-12-11: fresh read diff: fresh, 1 findings
- 2026-12-11: fixed Minor "'its badges go too' can read as 'keep them'": [002] step 5
  says "delete the template's badges".
