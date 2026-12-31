# mindRID — Compatibility Recheck Status

**Baseline:** V20.2 Composer + Compass Rebuild  
**Recheck date:** 18 December 2026  
**Status:** SOURCE-LEVEL COMPATIBILITY FIXES APPLIED / NOT DEPLOYED

## Confirmed
- Original archive passes ZIP integrity inspection.
- `app.js` passes Node.js syntax validation under Node 22.16.0.
- All baseline JavaScript regression/static-contract tests pass.
- Both account-deletion static and simulation suites pass.
- Browser Supabase SDK dependency is pinned to `@supabase/supabase-js@2.120.1` rather than a moving major-version alias.
- AI function now supports a comma-separated exact-origin allowlist, keeps the legacy single-origin environment variable, returns origin-specific CORS headers on success and errors, and handles preflight with HTTP 204.
- `supabase/config.toml` explicitly enables JWT verification for both authenticated Edge Functions.
- Added a compatibility-hardening regression test.

## Not verified / not performed
- No live Supabase credentials/project connection was available; no SQL or deployment action was performed.
- No actual Edge Function request, Gemini provider call, OAuth/email flow or database integration test was performed.
- Deno was not available in the build environment; Edge Function type-check was not performed.
- No real-browser, iOS/Android, cross-device concurrency, load or penetration test was performed.
- No DNS/hosting cutover was performed.

## Remaining production blockers
- Review and apply migrations in an isolated staging project, including the V20.2 Compass migration.
- Verify current database schema, RLS, grants, RPC authorization, Storage rules and account deletion with real anon/authenticated sessions.
- Deploy both Edge Functions with JWT verification enabled and configure `SUPABASE_URL`, `SUPABASE_ANON_KEY`, `GEMINI_API_KEY`, and optional `MINDRID_ALLOWED_ORIGINS`.
- Run browser/device end-to-end tests and backup/restore drill.
- Resolve documented V20.2 limitations: last-write-wins Compass sync, no complete local Compass cache purge on account deletion, no scheduled publishing, no rich-text editor and no PDF upload.
- V20.3–V20.7 are specification only; they are not included as implemented features.

**Release decision:** Do not treat this package as deployed or fully production-ready. It is a corrected source handoff that requires staging verification and release gates.
