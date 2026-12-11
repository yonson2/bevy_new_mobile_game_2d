# [016] Xcode 27: the UIScene life cycle, the default simulator

**Status:** done
**Milestone:** M1
**Depends on:** -
**Created:** 2026-12-11
**Closed:** 2026-12-11

## Problem
An app built with the iOS 27 SDK (Xcode 27) must use the UIScene life cycle. iOS 27 does
not start the template's app: "Application failed to launch: UIScene life cycle is
required for apps built with this SDK" ([015]). iOS 26 still starts it. winit 0.30, which
Bevy 0.20 uses, knows only the app delegate. Also, Xcode 27 has no "iPhone 16" simulator,
the `justfile`'s default.

## Approach
The owner's fix in two of the owner's games (Rix [129], FangFeed [382]):
- `mobile/ios/ios-src/Info.plist`: `UIApplicationSceneManifest`, one scene, no delegate
  class, no multiple scenes.
- `src/ios_scene.rs` (iOS only): observers pass the four scene notifications to winit's
  app delegate (Bevy makes the window on winit's `Resumed`); a system puts the window
  into the first `UIWindowScene`. Drop it when winit supports scenes (winit PR #4723).
- iOS dependencies: `block2` 0.5.1 and `raw-window-handle` 0.6.2 (both already in
  `Cargo.lock` through winit); objc2-foundation and objc2-ui-kit features.
- The `justfile`'s default simulator: iPhone 17. `docs/mobile.md`, `ARCHITECTURE.md`.
- Template version 2026.12.2.

## Verification
`just check` passes; clippy for `aarch64-apple-ios-sim` is clean with and without
`dev_tools`; `just ios-sim` on the iOS 27 iPhone 17 shows the title, the log has no
"UIScene life cycle is required" line, and after Settings in front the game comes back
and still draws; the same on the iOS 26.4 iPhone 17 Pro.

## Notes
- 2026-12-11: the owner pointed to his fix in `~/projects/rix` and `~/projects/fangfeed`.
- 2026-12-11: winit: no release supports scenes. crates.io: 0.30.13 is the last stable,
  0.31.0-beta.5 a beta; Bevy 0.20.1 takes 0.30. PR #4723 is still open. So the bridge.
- 2026-12-11: `src/ios_scene.rs` is FangFeed's file as is, without its issue numbers.
  Without the `NSThread` feature that Rix has: the template's `MainThreadMarker` builds
  without it. `Cargo.lock` gains no crate: only `block2 0.5.1` and `raw-window-handle` in
  the game's list.
- 2026-12-11: clippy for `aarch64-apple-ios-sim`, with and without `dev_tools`: clean.
  `cargo fmt --check`: clean.
- 2026-12-11: iOS 27.0 iPhone 17 (`IOS_SIM="iPhone 17" just ios-sim`): the title shows; no
  "UIScene life cycle is required" line in the log. Settings in front, then the game
  again: the same process (pid 50778), the title shows. The title does not move, so the
  two pictures show the window back, not new frames. iOS 26.4 iPhone 17 Pro: the same
  build, the same results.
- 2026-12-11: the tests ran muted: a `save.json` with `"sound": false` written into the
  app's data container (`xcrun simctl get_app_container <id> com.example.newgame data`,
  then `Library/Application Support/com.example.newgame/`) before the launch. The owner
  asked for no sound from the simulators.
- 2026-12-11: not tested: the iPad simulator (iOS 27.0's `backboardd` bug, Rix Notes),
  touch, a release archive, a phone.
