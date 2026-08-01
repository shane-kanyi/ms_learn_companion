# System Overview

## High-level architecture

```mermaid
flowchart TB
    subgraph Client["Flutter App (Android / Web / iOS / Desktop)"]
        UI[Presentation<br/>screens, widgets, Riverpod providers]
        Domain[Domain<br/>entities, use cases]
        Data[Data<br/>repositories, datasources]
        UI --> Domain --> Data
    end

    subgraph Supabase["Supabase Backend"]
        Auth[Supabase Auth]
        DB[(Postgres<br/>+ Row Level Security)]
        EdgeFn[Edge Functions<br/>Deno runtime]
    end

    subgraph External["External Services"]
        Entra[Microsoft Entra ID]
        Platform[Microsoft Learn<br/>Platform API]
        Claude[Claude API<br/>future]
        MCP[Microsoft Learn MCP<br/>future]
    end

    Data -- "Dio, over HTTPS" --> Auth
    Data -- "Dio, over HTTPS" --> DB
    Data -- "Dio, over HTTPS" --> EdgeFn

    EdgeFn -- "client secret, server-side only" --> Entra
    EdgeFn --> Platform
    EdgeFn -.future.-> Claude
    EdgeFn -.future.-> MCP
```

**The one rule this whole architecture exists to enforce:** the Flutter app never holds a secret and never talks to Microsoft or Claude directly. It only talks to Supabase. See [DECISIONS.md](../../DECISIONS.md) ADR-007.

## Component map

| Component | Responsibility |
|---|---|
| `lib/app/` | App shell — theme, router, top-level `MaterialApp.router` |
| `lib/core/` | Cross-feature concerns: config (`AppConfig`), constants, error types, network client setup, utils |
| `lib/features/<name>/data/` | Datasources (mock + live) and repository implementations |
| `lib/features/<name>/domain/` | Entities and repository interfaces — no Flutter/Dio imports, pure Dart |
| `lib/features/<name>/presentation/` | Screens, widgets, Riverpod providers |
| `lib/shared/` | Widgets/services reused by more than one feature |
| Supabase Auth | User accounts, session tokens |
| Supabase Postgres | Bookmarks, progress tracking, quiz results, cached catalogue data — all behind Row Level Security |
| Supabase Edge Functions | The only code allowed to hold secrets and call external APIs |

Each `features/<name>/domain/repositories/` interface has (at minimum) a mock implementation and a live implementation in `data/repositories/`; which one is wired up is decided by `AppConfig.useMockData` (see ADR-008).

## Authentication flow (planned — Phase 1/2)

1. User signs in via Supabase Auth (email/password or OAuth provider — decided in Phase 1) from Flutter.
2. Flutter holds only the Supabase session token (managed by the `supabase_flutter`/Supabase Auth client).
3. When the app needs Microsoft Learn Platform API data, it calls a Supabase Edge Function, passing the Supabase session token (to prove *who the app user is*, for logging/rate-limiting) — not a Microsoft token.
4. The Edge Function separately authenticates to Microsoft Entra ID using its own stored client credentials (a service-level identity, not the end user's Microsoft identity, unless/until a user-delegated flow is specifically needed) and calls the Platform API.
5. The Edge Function returns normalized JSON to Flutter. Flutter never sees a Microsoft token or client secret.

## API flow (planned — Phase 2/3)

```text
Flutter repository (data/datasources/)
  -> Dio -> Supabase Edge Function (supabase/functions/learn-platform-catalog/)
       -> Microsoft Entra ID (token acquisition, cached/server-side)
       -> Microsoft Learn Platform API (actual content fetch)
       <- JSON response
  <- normalized DTO -> mapped to domain entity -> exposed via Riverpod provider -> UI
```

Mock mode short-circuits this: `data/datasources/` has a mock datasource returning local fixture data, so the same repository/domain/presentation code runs whether `USE_MOCK_DATA` is true or false.

## Backend flow

- Postgres schema and migrations live in `supabase/migrations/`, applied via `supabase db push` (Phase 1 onward).
- Edge Functions live in `supabase/functions/<function-name>/`, each a standalone Deno program (e.g. `learn-platform-catalog/`, later `claude-tutor/`).
- Secrets are set with `supabase secrets set KEY=value` and read inside functions via `Deno.env.get(...)` — never committed to git.

## Future AI architecture (Phase 9–11)

- **AI Tutor (mock):** local, rule-based/canned responses in Flutter — no external calls, proves the UI/UX first (Phase 9).
- **Claude integration:** a `claude-tutor` Edge Function holds the Claude API key and proxies requests from Flutter, likely enriched with Microsoft Learn MCP context server-side (Phase 10).
- **Certification Coach:** builds on both the catalogue data and AI Tutor to recommend a study path (Phase 11).
- Microsoft Learn MCP, if used, is called only from Edge Functions, per ADR-007 — it is context enrichment for the AI features, not a catalogue data source (that's the Platform API's job, per ADR-006).

## Deployment considerations

- Flutter: Android first (Play Store internal testing eventually), Web second (static hosting, e.g. Firebase Hosting/Vercel/Netlify — not yet decided), iOS and Desktop later.
- Supabase: hosted Supabase project (not self-hosted) to avoid operating infrastructure while learning.
- Edge Functions deploy via `supabase functions deploy <name>`.
- No secrets in git at any point — `.env` is gitignored, `.env.example` documents the shape only (see [.env.example](../../.env.example)).

This document is updated whenever the architecture changes — see the branch completion checklist in [CONTRIBUTING.md](../../CONTRIBUTING.md).
