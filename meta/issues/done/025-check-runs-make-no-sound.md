# [025] Check runs make no sound

**Status:** done
**Milestone:** M2
**Depends on:** [023]
**Created:** 2026-12-11
**Closed:** 2026-12-11

## Problem
During the [023] test run the owner heard the game's sounds: each `just check` plays nine
replay runs, and each `just shot` plays its scene. A shot run sets `GlobalVolume` to
silent at startup, but on the first frame `apply_sound_setting` reads the Sound setting
(on by default) and sets it back to full. The iOS simulator plays through the Mac's
speakers. No rule says that a check is silent.

## Approach
- `src/audio.rs`: a `Silent` resource. With it, `apply_sound_setting` keeps the volume
  silent whatever the setting says; the sounds still start and log. The simulator build
  (`target_env = "sim"`) inserts it. A test: `Silent` wins over the setting.
- `src/dev_tools.rs`: a shot or replay run inserts `Silent` in place of the startup
  volume.
- The rule: `AGENTS.md`, hard rule 7, "Check without a window or a sound"; a line in
  `docs/dev-harness.md`, `docs/mobile.md` (the simulator) and the `audio` row of
  `ARCHITECTURE.md`. The emulator already starts with `-no-audio`.

## Verification
`cargo test silent_wins_over_the_sound_setting` passes; `cargo clippy --lib --target
aarch64-apple-ios-sim -- -D warnings` passes (it compiles the simulator line), and
`rustc --print cfg --target aarch64-apple-ios-sim` prints `target_env="sim"`;
`grep -n "or a sound" AGENTS.md` finds rule 7; `just check` passes.

## Notes
- 2026-12-11: owner: all headless check runs are muted, and a rule says so.
- 2026-12-11: the cause: `Save` counts as changed when it is added, so
  `apply_sound_setting` runs on the first frame and set the volume back to full after
  the shot run's startup mute.
- 2026-12-11: Verification: the test passes; `cargo clippy --lib --target
  aarch64-apple-ios-sim -- -D warnings` passes (it compiled `game`); `rustc --print cfg`
  prints `target_env="sim"`; rule 7 is at `AGENTS.md:44`. A gameplay shot still logs
  `audio: audio/music/title.ogg starts` and `game.ogg starts`. The replay hashes do not
  move.
- 2026-12-11: fresh read diff: fresh, 3 findings
- 2026-12-11: fixed Minor "the test leans on the default setting": it sets
  `settings.sound = true` itself.
- 2026-12-11: fixed Minor "`Silent` works only from the first frame": the doc comment,
  hard rule 7 and the `ARCHITECTURE.md` row say "at startup".
- 2026-12-11: fixed Minor "the `audio` row's last column misses `Silent`": it names
  `insert_resource(Silent)`.
- 2026-12-11: the reader ran `rustc --print cfg`, a query that builds nothing. The guard
  found no change.
- 2026-12-11: no re-read: no Blocker, and no fix did more than its finding asked.
