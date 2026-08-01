# Flutter Project Setup

## How this project was created

```bash
flutter create \
  --org com.shanekanyi \
  --project-name ms_learn_companion \
  --platforms=android,web,ios,linux \
  --description "Unofficial Microsoft Learn companion app: discover content, track progress, plan study, and revise for Microsoft certifications." \
  ms_learn_companion
```

`--platforms` limits which platform folders get generated. macOS/Windows folders were intentionally left out since neither is an initial target platform (see [PROJECT_ROADMAP.md](../../PROJECT_ROADMAP.md) — "Do not optimize for all platforms at once").

## Dependencies added

```bash
flutter pub add flutter_riverpod go_router dio flutter_dotenv
```

| Package | Purpose |
|---|---|
| `flutter_riverpod` | State management / dependency injection |
| `go_router` | Declarative routing |
| `dio` | HTTP client for talking to Supabase Edge Functions |
| `flutter_dotenv` | Reserved for future local/non-secret config loading (mock mode currently uses `--dart-define`, see below) |

## Running the app

```bash
flutter pub get
flutter analyze
flutter test
flutter run -d chrome                 # web
flutter run                            # prompts for a connected device/emulator
flutter emulators --launch <id>        # start an Android emulator first, if needed
```

## Mock mode

The app defaults to mock mode (no real backend calls) via a compile-time flag:

```bash
flutter run --dart-define=USE_MOCK_DATA=true   # default, no flag needed
flutter run --dart-define=USE_MOCK_DATA=false --dart-define=SUPABASE_URL=... --dart-define=SUPABASE_ANON_KEY=...
```

See [lib/core/config/app_config.dart](../../lib/core/config/app_config.dart) and [.env.example](../../.env.example) for the full list of build-time variables (all non-secret — see [environment variable strategy](../../.env.example) and [DECISIONS.md](../../DECISIONS.md) ADR-007/ADR-008).

## Project structure

```text
lib/
  main.dart              # entry point: ProviderScope -> MsLearnCompanionApp
  app/                   # app.dart, router.dart, theme.dart
  core/                  # config, constants, errors, network, utils (cross-feature)
  features/<name>/
    data/                # datasources, models, repository implementations
    domain/               # entities, repository interfaces, use cases
    presentation/         # screens, widgets, providers
  shared/                 # widgets/services reused across features
```

Each feature is self-contained and depends on `core/` and `shared/`, not on other features directly — see [docs/architecture/system-overview.md](../architecture/system-overview.md).
