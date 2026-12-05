# Changelog

All notable changes to this project are documented here.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added

- Initial Flutter project scaffold (`flutter create`), targeting Android, Web, iOS, and Linux desktop.
- App shell: `MaterialApp.router` with Riverpod `ProviderScope`, GoRouter, Material 3 light/dark theme.
- `AppConfig` with mock-mode flag (`USE_MOCK_DATA`, defaults to `true`) and Supabase URL/anon key placeholders read from `--dart-define`.
- `lib/` and `docs/` folder structure for the planned feature-first architecture (`core/`, `features/*`, `shared/`).
- Documentation foundation: README, this changelog, `PROJECT_ROADMAP.md`, `DECISIONS.md`, `CONTRIBUTING.md`, `docs/learning-journal.md`, `docs/architecture/system-overview.md`, `docs/setup/*`.
- Local development environment: Android SDK cmdline-tools + licenses, Android emulator, Supabase CLI, Deno, GitHub CLI, Flutter/Dart VS Code extensions.

### Changed

### Fixed

- Documented the `openjdk-21-jdk` vs. `-jre` gotcha and a Gradle journal-cache corruption issue that both surface as a misleading "does not provide the required capabilities: [JAVA_COMPILER]" error on first Android build, since `flutter doctor` doesn't catch either.

<!--
Template for future entries:

## [Unreleased]

### Added

### Changed

### Fixed
-->
