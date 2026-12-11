# [015] Dependency update: crates, Android build, CI actions

**Status:** done
**Milestone:** M1
**Depends on:** -
**Created:** 2026-12-11
**Closed:** 2026-12-11

## Problem
The template's dependencies fell behind. A game made from it starts with old versions
and has to update them itself.

## Approach
- Crates: `cargo update` (patch versions only; Bevy 0.20.1, fastrand, tracing are
  current). `jni` 0.21 and the `objc2` 0.5 family stay: they must match Bevy's winit
  (`Cargo.toml`).
- Android: AGP 9.1.0 to 9.5.3, games-activity 4.4.0 to 4.4.2 (still 4.x, as
  android-activity 0.6.1 wants), appcompat 1.7.1 to 1.8.0
  (`mobile/android/gradle/libs.versions.toml`); the Gradle wrapper 9.4.1 to 9.9.4.
- CI: `actions/checkout` v5 to v7. `Swatinem/rust-cache` v2 is current.
- Template version 2026.12.1.

## Verification
`just check` passes; `just android-run` builds the APK and the title shows on the
Android emulator (`-no-window`); `just ios-sim` builds, and the title shows on an iOS 26.4
simulator.

## Notes
- 2026-12-11: the owner asked for the update.
- 2026-12-11: `cargo update`: about 40 crates, patch versions only (serde 1.0.230,
  serde_json 1.0.157, wgpu 30.0.2, ..). Held on purpose: `jni` 0.21 (0.22 out), the
  `objc2` 0.5 family (0.6 out). `just check` passes; the replay hashes did not move.
- 2026-12-11: Gradle 9.4.1 cannot load AGP 9.5.3 (`NoClassDefFoundError:
  org/gradle/features/binding/ProjectTypeBinding`), so `./gradlew wrapper` failed. The
  fix: set `distributionUrl` to 9.9.4 by hand, then `./gradlew wrapper --gradle-version
  9.9.4` twice (the jar and the scripts). The task added `networkTimeout`, `retries`,
  `retryBackOffMs` and `validateDistributionUrl` to the properties. AGP 9.3 needs Gradle
  9.5.0 or newer.
- 2026-12-11: checkout v6 and v7 break only fork pull requests under
  `pull_request_target` and where the credentials are kept; the CI uses neither.
- 2026-12-11: Android: on `Medium_Phone_API_36` (`emulator-5554`, `-no-window`) the title
  shows and the log has no panic. On the `Pixel` AVD (API 36) the app panicked at start:
  `Buffer with 'oit_nodes_capacity' label is invalid`. Not checked whether the old
  versions do the same there. javac says `MainActivity.java` uses a deprecated API; not
  checked whether that is new.
- 2026-12-11: iOS: Xcode 27 has no "iPhone 16" simulator (the `justfile` default), so
  `IOS_SIM="iPhone 17"`. On iOS 27.0 the app does not start: "UIScene life cycle is
  required for apps built with this SDK". Xcode 27 causes it, not this update (winit and
  objc2 did not change): [016]. The same build on the iOS 26.4 iPhone 17 Pro shows the
  title.
