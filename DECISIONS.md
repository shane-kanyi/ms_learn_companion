# Architectural Decision Records

Each entry documents a significant decision: not just *what* we chose, but *why*. Format loosely follows [Michael Nygard's ADR template](https://cognitect.com/blog/2011/11/15/documenting-architecture-decisions).

---

## ADR-001: Flutter as the client framework

**Context:** Need a single codebase that targets Android first, then Web, then iOS, then Desktop, without maintaining four separate native codebases while learning.

**Decision:** Use Flutter/Dart for the client application.

**Consequences:** One language and one UI toolkit across all four target platforms. Trade-off: Dart/Flutter-specific knowledge doesn't transfer as directly to native Android/iOS work, but matches the explicit multi-platform roadmap (Android → Web → iOS → Desktop) better than a native-first approach would.

**Phase introduced:** Phase 0

---

## ADR-002: Supabase as the backend

**Context:** Need auth, a relational database, and a place to run server-side code that holds secrets (Microsoft client secret, future Claude API key) — without hand-rolling and hosting a custom backend.

**Decision:** Use Supabase (Postgres + Auth + Edge Functions) as the backend.

**Consequences:** Managed Postgres with Row Level Security gives real relational modeling (important for catalogue/bookmark/progress data) rather than a NoSQL document store. Edge Functions (Deno-based) give us a place to proxy the Microsoft Learn Platform API and (later) Claude without embedding secrets in the Flutter app. Trade-off: vendor coupling to Supabase's platform, accepted because it removes the need to run and secure our own server infrastructure while learning.

**Phase introduced:** Phase 0 (implementation begins Phase 1)

---

## ADR-003: Riverpod for state management

**Context:** Need a state management approach that scales from a placeholder screen (Phase 0) to catalogue browsing, auth state, bookmarks, and quiz state (later phases), and that's testable without a `BuildContext`.

**Decision:** Use Riverpod (`flutter_riverpod`) as the primary state management solution.

**Consequences:** Providers are declared outside the widget tree, so business logic (repositories, use cases) can be unit-tested independently of widgets. Compile-time safety catches missing providers early. Trade-off: another concept to learn on top of Flutter itself, accepted because it's the currently recommended successor to `provider` and fits a feature-first architecture (each feature owns its own providers under `presentation/providers/`).

**Phase introduced:** Phase 0

---

## ADR-004: GoRouter for navigation

**Context:** Need declarative routing that supports deep links (e.g. opening a specific module or certification detail screen directly) and works consistently across mobile and web.

**Decision:** Use `go_router`.

**Consequences:** URL-based routing works naturally on Flutter Web and maps cleanly to future deep-linking (e.g. sharing a link to a certification). It's maintained by the Flutter team, reducing the risk of the package going stale.

**Phase introduced:** Phase 0

---

## ADR-005: Dio for networking

**Context:** All Flutter network calls go to Supabase Edge Functions (never directly to Microsoft or Claude — see ADR-007). Need an HTTP client with interceptors for attaching Supabase auth headers and normalizing errors.

**Decision:** Use `dio`.

**Consequences:** Interceptor support makes it straightforward to attach the Supabase session token to every request and centralize error handling/retries. Trade-off: `dio` is heavier than the built-in `http` package, accepted for the interceptor ergonomics.

**Phase introduced:** Phase 0 (first real usage begins Phase 3)

---

## ADR-006: Microsoft Learn Platform API over the Catalog API

**Context:** Microsoft exposes two content APIs: the older Learn Catalog API and the newer Learn Platform API.

**Decision:** Build the catalogue around the Microsoft Learn **Platform** API from the start, not the Catalog API.

**Consequences:** Platform API exposes richer entities (Units, Applied Skills, Instructor-led Courses, and more complete Certification/Exam metadata) that the Catalog API doesn't. Trade-off: Platform API requires authenticated access via Microsoft Entra ID (the Catalog API is a simpler public/unauthenticated endpoint), which is why an auth proxy (Phase 2) is needed before any live catalogue data can flow — hence mock mode exists so development isn't blocked on Entra ID onboarding (see ADR-008).

**Phase introduced:** Phase 0 (implementation begins Phase 2)

---

## ADR-007: All external API calls proxied through Supabase Edge Functions

**Context:** Microsoft Entra ID client secrets, and later a Claude API key, must never be embedded in a distributed Flutter app (Android/iOS/Web builds can all be decompiled or inspected).

**Decision:** Flutter never calls the Microsoft Learn Platform API, Microsoft Entra ID token endpoints, or the Claude API directly. It only ever calls Supabase Edge Functions, which hold the actual secrets as Supabase secrets and make the outbound calls server-side. Microsoft Learn MCP, if adopted later, follows the same rule — accessed only from Edge Functions, never from Flutter.

**Consequences:** Secrets stay server-side always. Edge Functions become the single place to add caching, rate-limiting, and request validation in front of external APIs. Trade-off: every new external integration needs a corresponding Edge Function, which is more upfront work than calling an API directly from the client — accepted as non-negotiable for security.

**Phase introduced:** Phase 0 (implementation begins Phase 2)

---

## ADR-008: Mock mode until onboarding is complete

**Context:** Microsoft Entra ID app registration and Supabase project provisioning are external, account-gated steps that take time and aren't needed to make progress on UI/architecture work.

**Decision:** `AppConfig.useMockData` (default `true`, controlled via `--dart-define=USE_MOCK_DATA`) lets every feature be built and tested against local mock data before the real backend exists, and the same feature code should work unmodified once switched to live data.

**Consequences:** UI and state-management work (catalogue browser, bookmarks, quizzes) can proceed in parallel with backend/auth onboarding rather than being blocked by it. Trade-off: repositories must be written against an interface that has both a mock and a live implementation from day one, which is slightly more design work upfront.

**Phase introduced:** Phase 0

---

## ADR-009: MIT license

**Context:** This is a public portfolio project; a license clarifies what others may do with the code.

**Decision:** License the repository under MIT.

**Consequences:** Permissive and simple — signals the code is open to reference/reuse without imposing significant obligations on downstream users. No effect on Microsoft's own trademarks/content, which remain Microsoft's regardless of this repo's license (see the compliance note in the README).

**Phase introduced:** Phase 0
