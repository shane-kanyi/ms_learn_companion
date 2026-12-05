# Project Roadmap

Tracks phases for MS Learn Companion. Each phase is its own branch and mini-project — see [CONTRIBUTING.md](CONTRIBUTING.md) for the branch/PR workflow and [docs/learning-journal.md](docs/learning-journal.md) for what was learned along the way.

## Completed Phases

### Phase 0 — `chore/project-setup`

Environment setup, Flutter project creation, GitHub repo initialization, documentation foundation, folder structure.

## Active Phase

_None — Phase 0 in review, awaiting go-ahead for Phase 1._

## Upcoming Phases

| Phase | Branch | Goal |
|---|---|---|
| 1 | `chore/supabase-foundation` | Supabase project, CLI setup, environment strategy, Edge Function foundation |
| 2 | `feature/platform-api-auth-proxy` | Microsoft Learn Platform API integration architecture, Entra ID auth proxy, mock mode |
| 3 | `feature/platform-api-client` | Flutter client for the Platform API, live/mock switching |
| 4 | `feature/catalog-models` | Data models for modules, learning paths, certifications, exams |
| 5 | `feature/catalog-browser-ui` | Catalogue browser, search, filters, detail screens |
| 6 | `feature/bookmarks` | Bookmarks |
| 7 | `feature/study-tracking` | Progress tracking |
| 8 | `feature/quiz-engine-mock` | Practice quizzes (mock content) |
| 9 | `feature/ai-tutor-mock` | Local/mock AI Tutor |
| 10 | `feature/claude-api-integration` | Claude API integration via Edge Functions |
| 11 | `feature/certification-coach` | Certification planning and guidance |

## Stretch Goals

- Microsoft Learn MCP integration for AI context enrichment (backend-only, never called directly from Flutter).
- Revision reminders / spaced-repetition study planning.
- Desktop and iOS polish once Android + Web are solid.

## Technical Debt

_None yet — tracked here as it accrues._

## Known Limitations

- App currently runs only in mock mode; no live Supabase or Microsoft Learn Platform API integration yet (by design — see [DECISIONS.md](DECISIONS.md)).
- Linux desktop toolchain (`clang++`, `cmake`, `ninja`, GTK 3 dev libs) is not installed locally; desktop is the fourth-priority target platform and isn't needed until then.
