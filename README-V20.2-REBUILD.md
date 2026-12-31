# mindRID V20.2 — Composer & Compass Consolidation

## Included
- Composer simplified: main writing, attachment, identity, audience and publish remain visible. Feeling, topic, vibe and location are under a collapsed More options disclosure.
- Private account-scoped Compass document storage in Supabase; local browser copy retained as fallback.
- Authenticated AI Edge Function verifies bearer token against Supabase Auth, checks origin, limits input and applies a per-isolate request throttle.

## Supabase
Review and apply `MIGRATION-V20.2-COMPASS-SUPABASE-SYNC.sql` in SQL Editor after taking a backup. It creates one private JSON document per user, RLS owner-only, FK cascade on auth-user deletion. This migration has NOT been executed.

## Edge Function deployment
Deploy `supabase/functions/mind-compass-assist/index.ts`. Required secrets/config: `SUPABASE_URL`, `SUPABASE_ANON_KEY`, `GEMINI_API_KEY`; optional `GEMINI_MODEL` (defaults to `gemini-2.5-flash`); `MINDRID_ALLOWED_ORIGINS` accepts a comma-separated exact-origin allowlist and defaults to `https://mindrid.com,https://www.mindrid.com`; the legacy single-origin `MINDRID_ALLOWED_ORIGIN` remains supported. `supabase/config.toml` explicitly keeps JWT verification enabled for both authenticated functions. Keep JWT verification enabled. Configure platform-level/distributed rate limiting before broad production enablement; included in-memory throttle is per isolate only.

## Sync limits
First sync uses the remote document when present; otherwise uploads the existing local document. Later saves write through to Supabase. This is last-write-wins, not conflict-free concurrent multi-device merging. Do not edit simultaneously on multiple devices until merge/version conflict handling is added. Local browser data is retained.

## Required owner actions
1. Back up Supabase. 2. Review/apply migration. 3. Deploy function and set secrets. 4. Test one account across two browsers and two separate accounts. 5. Test public/selected/private Whispers and account deletion.

## Not implemented / not claimed
Scheduling, rich-text editor, PDF upload, conflict-free concurrent sync, complete local-cache purge on account deletion, live deployment, live Supabase tests, real provider test, and iOS/Android visual QA are not included.
