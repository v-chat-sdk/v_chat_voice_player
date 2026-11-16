# Repository Guidelines

## Project Structure & Module Organization

`lib/v_chat_voice_player.dart` is the public package entrypoint; export new public APIs there intentionally. Core implementation lives in `lib/src/`: playback orchestration and immutable state are in the top-level files, platform/cache/audio adapters are under `services/`, reusable logic is under `helpers/`, and visual components are under `widgets/`. The cross-platform demo is a separate Flutter app in `example/`. Tests belong in `test/`; the existing `v_chat_voice_player_test.dart` is currently only a placeholder.

## Flutter 3.50 verification workflow

Use the installed project-compatible Flutter 3.50/Dart 3.14 SDK. Keep direct `material_ui`/`cupertino_ui` dependencies consistent with their imports; design widgets no longer come from `flutter/material.dart` or `flutter/cupertino.dart`. Prefer neutral Flutter libraries when design widgets are unnecessary. Preserve this project's architecture and public contracts.

Resolve dependencies from each affected package root with `flutter pub get --no-example`. For a design migration, run `dart fix --apply --code=migrate_design_widgets` and review its output. After every code edit, run these commands sequentially from the affected package root:

```sh
dart fix --apply
dart format .
flutter analyze
```

Fix and format must finish before analysis or tests. Analyzer-only verification is the default. Run a focused test or build when requested or needed to prove a specific behavior change; choose the smallest useful check. Passing analysis does not prove runtime, provider, native linking, or integration behavior. Never suppress maintained-source diagnostics to obtain a pass. Preserve tool-owned generated files.

Existing web runners: `example`. When a run is requested, use the existing web development workflow with one explicitly selected target and port, then inspect it with Playwright MCP. An explicitly requested `flutter build web` is a compile check, separate from the development run. Do not add web targets merely to validate a migration.

Use a reachable physical Android device only when web is unsupported and device execution is requested. No emulator or simulator is authorized. This Linux VPS cannot execute native iOS/macOS builds or assume access to a phone attached to the Mac. Observe the global 500 MB download rule and preserve existing edits, credentials, caches, and running sessions. Do not push, publish, deploy, or run native builds without task authorization.

Use one handwritten class/widget per file; a StatefulWidget and its paired State may share a file. Apply SOLID without speculative abstractions. Keep UI, coordination, domain behavior, transport, persistence, and provider mechanics in their existing layers; use explicit types and correct async ownership/disposal. Do not impose another project’s state management or architecture.


## Coding Style & Naming Conventions

Use null-safe, idiomatic Dart and the standard formatter (two-space indentation). Name files `snake_case.dart`, types `UpperCamelCase`, members `lowerCamelCase`, and private implementation details with a leading underscore. Prefer `const` constructors, document public APIs with `///`, and keep state immutable through `VoiceStateModel`/`copyWith` patterns. Add customization through the appropriate config class and update its `copyWith` method.

## Testing Guidelines

Use `flutter_test` and name files `*_test.dart`, mirroring the corresponding `lib/src/` area. Cover controller state transitions, seek/playback lifecycle, configuration defaults, and widget interactions. Keep unit tests deterministic and avoid live network or device audio dependencies. No minimum coverage threshold is configured, so PRs should add meaningful regression coverage for changed behavior.

## Commit & Pull Request Guidelines

Recent history favors concise subjects such as `Refactor: Extract audio services` and release commits such as `v3.1.4: Update ...`. Use an imperative, one-line summary; reserve version prefixes for releases. PRs should explain behavior and platform impact, link relevant issues, list validation commands, and include screenshots or recordings for visualizer/UI changes. Update `CHANGELOG.md` for user-visible changes.

## Platform and Repository Safety

Preserve the standard-audio versus iOS WebM/VLC routing and dispose controllers/subscriptions on every path. Never commit credentials, signing files, `.dart_tool/`, or `build/` output.

## Local package migration dependencies

The development overrides in `pubspec_overrides.yaml`, `example/pubspec_overrides.yaml` point to migrated sibling packages in the organized workspace. Keep the relative layout when developing this migration. Hosted releases may still expose legacy Material theme types. Before distributing a checkout independently, release compatible dependency versions and update its hosted constraints; do not publish local paths or force incompatible overrides.
