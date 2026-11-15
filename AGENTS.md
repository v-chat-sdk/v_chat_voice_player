# Repository Guidelines

## Project Structure & Module Organization

`lib/v_chat_voice_player.dart` is the public package entrypoint; export new public APIs there intentionally. Core implementation lives in `lib/src/`: playback orchestration and immutable state are in the top-level files, platform/cache/audio adapters are under `services/`, reusable logic is under `helpers/`, and visual components are under `widgets/`. The cross-platform demo is a separate Flutter app in `example/`. Tests belong in `test/`; the existing `v_chat_voice_player_test.dart` is currently only a placeholder.

## Build, Test, and Development Commands

- `flutter pub get` installs package dependencies.
- `flutter analyze` applies `analysis_options.yaml` and `flutter_lints` checks.
- `dart format lib test example/lib` formats maintained Dart sources.
- `flutter test` runs the package test suite; add `--coverage` when reviewing coverage locally.
- `cd example && flutter pub get && flutter run` launches the integration example.
- `cd example && flutter build web` performs a representative compile check; use the relevant platform build when changing native playback behavior.
- `flutter pub publish --dry-run` validates package metadata and contents before a release. Do not publish from routine contributor work.

## Coding Style & Naming Conventions

Use null-safe, idiomatic Dart and the standard formatter (two-space indentation). Name files `snake_case.dart`, types `UpperCamelCase`, members `lowerCamelCase`, and private implementation details with a leading underscore. Prefer `const` constructors, document public APIs with `///`, and keep state immutable through `VoiceStateModel`/`copyWith` patterns. Add customization through the appropriate config class and update its `copyWith` method.

## Testing Guidelines

Use `flutter_test` and name files `*_test.dart`, mirroring the corresponding `lib/src/` area. Cover controller state transitions, seek/playback lifecycle, configuration defaults, and widget interactions. Keep unit tests deterministic and avoid live network or device audio dependencies. No minimum coverage threshold is configured, so PRs should add meaningful regression coverage for changed behavior.

## Commit & Pull Request Guidelines

Recent history favors concise subjects such as `Refactor: Extract audio services` and release commits such as `v3.1.4: Update ...`. Use an imperative, one-line summary; reserve version prefixes for releases. PRs should explain behavior and platform impact, link relevant issues, list validation commands, and include screenshots or recordings for visualizer/UI changes. Update `CHANGELOG.md` for user-visible changes.

## Platform and Repository Safety

Preserve the standard-audio versus iOS WebM/VLC routing and dispose controllers/subscriptions on every path. Never commit credentials, signing files, `.dart_tool/`, or `build/` output.
