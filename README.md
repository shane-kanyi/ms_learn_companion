# MS Learn Companion

> This is an unofficial learning companion. Always verify details on Microsoft Learn.

An unofficial companion app for [Microsoft Learn](https://learn.microsoft.com) that helps learners discover modules, learning paths, applied skills, and certifications; track progress; plan study; and revise — while always directing users back to official Microsoft Learn content for the source of truth.

This is a personal learning + portfolio project, built incrementally and documented as it goes. See [docs/learning-journal.md](docs/learning-journal.md) for the running log of what was built and learned at each phase.

## Project Status

**Current phase:** Phase 0 — `chore/project-setup` (environment, project scaffold, documentation foundation)

**Completed:**

- Flutter project scaffolded (Android, Web, iOS, Linux desktop targets registered)
- App shell wired up: Riverpod (`ProviderScope`), GoRouter, Material 3 theme
- Documentation foundation (this README, CHANGELOG, roadmap, ADRs, learning journal, setup guides)
- Local dev environment configured (Flutter, Android SDK + emulator, Supabase CLI, Deno, `gh` CLI)

**Not yet built:** Supabase backend, Microsoft Entra ID auth, Microsoft Learn Platform API integration, catalogue browsing, bookmarks, progress tracking, quizzes, AI Tutor, Certification Coach. See [PROJECT_ROADMAP.md](PROJECT_ROADMAP.md) for the phase-by-phase plan.

## Architecture Summary

```text
Flutter (Android/Web/iOS/Desktop)
        │  (never holds secrets)
        ▼
Supabase (Auth, Postgres, Edge Functions)
        │
        ▼
Microsoft Learn Platform API   (primary catalogue source)
Microsoft Entra ID             (auth for Platform API access)
Claude API                     (future: AI Tutor / Certification Coach)
Microsoft Learn MCP            (future: AI context enrichment, backend-only)
```

Flutter talks **only** to Supabase (Auth + Postgres + Edge Functions). All calls to the Microsoft Learn Platform API, Microsoft Entra ID token exchange, and (later) the Claude API happen inside Supabase Edge Functions, where secrets are stored as Supabase secrets — never inside the Flutter app. Full detail: [docs/architecture/system-overview.md](docs/architecture/system-overview.md).

## Tech Stack

| Layer | Choice | Why |
|---|---|---|
| Frontend | Flutter / Dart | Single codebase, Android-first with Web/iOS/Desktop later |
| State management | [Riverpod](https://riverpod.dev) | Compile-safe DI + state, testable, no BuildContext coupling |
| Routing | [GoRouter](https://pub.dev/packages/go_router) | Official Flutter team package, declarative + deep-link friendly |
| Networking | [Dio](https://pub.dev/packages/dio) | Interceptors, typed errors, easier to layer auth headers onto |
| Backend | Supabase (Postgres, Auth, Edge Functions) | Managed Postgres + auth + serverless functions without running our own infra |
| Content source | Microsoft Learn **Platform** API (not the older Catalog API) | Richer data: modules, units, learning paths, applied skills, certifications, exams |
| Auth to Microsoft | Microsoft Entra ID, via Edge Functions only | Client secrets must never live in a Flutter app |

Rationale for each decision is recorded in [DECISIONS.md](DECISIONS.md) (ADR style).

## Setup Instructions

See the step-by-step guides in [docs/setup/](docs/setup/):

- [ubuntu-development-setup.md](docs/setup/ubuntu-development-setup.md) — all system-level tooling
- [flutter-setup.md](docs/setup/flutter-setup.md) — Flutter/Dart project setup and running the app
- [git-workflow.md](docs/setup/git-workflow.md) — branching, commits, PRs
- [supabase-setup.md](docs/setup/supabase-setup.md) — Supabase CLI and project linkage (from Phase 1 onward)

Quick start once tooling is installed:

```bash

git clone <your-fork-or-repo-url>
cd ms_learn_companion
flutter pub get
flutter test
flutter run -d chrome        # or: flutter run -d <android-device-id>
```

The app currently runs entirely in **mock mode** (`USE_MOCK_DATA=true` by default — see [lib/core/config/app_config.dart](lib/core/config/app_config.dart)) since Supabase and Microsoft Entra ID onboarding haven't happened yet.

## Development Workflow

- Never commit directly to `main`. Work happens on feature/chore branches (`feature/x`, `chore/x`) — see [docs/setup/git-workflow.md](docs/setup/git-workflow.md).
- Every branch updates documentation as part of its Definition of Done: README, CHANGELOG, roadmap, ADRs (if applicable), feature docs (if applicable), and the learning journal.
- Small, focused commits with clear messages.

Common commands:

```bash
flutter analyze          # static analysis
flutter test             # unit/widget tests
flutter run -d chrome     # run on web
flutter run               # run on connected device/emulator
dart format .              # format code
```

## Current Features

- App shell (theme, router, mock-mode config) — placeholder home screen only.

## Upcoming Features

See [PROJECT_ROADMAP.md](PROJECT_ROADMAP.md) for the full phase list: Supabase foundation → Microsoft Learn Platform API auth proxy → API client → catalogue models → catalogue browser UI → bookmarks → study tracking → quiz engine → AI Tutor → Claude integration → Certification Coach.

## Screenshots

_None yet — will be added once the catalogue browser UI ships (`feature/catalog-browser-ui`)._

## How to Contribute

This is currently a solo learning project, but it's built as if it were a real open-source codebase. See [CONTRIBUTING.md](CONTRIBUTING.md) for branch naming, commit conventions, and the PR checklist.

## Compliance Note

MS Learn Companion is an **unofficial**, independent project. It is not affiliated with, endorsed by, or sponsored by Microsoft. All Microsoft Learn content, trademarks, and certification information belong to Microsoft; this app only helps organize and navigate that content, and always links back to the official Microsoft Learn platform as the source of truth.
