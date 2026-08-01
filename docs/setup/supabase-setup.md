# Supabase Setup

Status: **Not yet provisioned.** Full setup happens in Phase 1 (`chore/supabase-foundation`). This file exists now so the setup docs are complete from Phase 0 onward, and will be filled in as Phase 1 happens.

## What's already in place (Phase 0)

The Supabase CLI is installed locally — see [ubuntu-development-setup.md](ubuntu-development-setup.md#supabase-cli).

```bash
supabase --version
```

## What Phase 1 will cover

- Creating the Supabase project (hosted) and linking it locally: `supabase login`, `supabase link`.
- `supabase/migrations/` — first schema migration(s).
- `supabase/functions/` — first Edge Function scaffold.
- Environment/secrets strategy: what goes in `.env` (local, gitignored) vs. `supabase secrets set` (deployed Edge Function secrets) vs. Supabase project settings (anon key, safe to embed client-side).
- Local development loop: `supabase start` (local Postgres + Auth + Studio via Docker) vs. developing against the hosted project directly.

This section will be expanded with real commands, connection details (excluding secrets), and the RLS policy approach once Phase 1 is underway.
