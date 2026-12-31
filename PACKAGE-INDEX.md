# mindRID Complete Go-Live Handoff Package

This archive includes the V20.2 source baseline plus launch documentation.

- `README.md` — project overview.
- `README-V20.2-REBUILD.md` — exact V20.2 scope and setup notes.
- `GO-LIVE-STATUS.md` — what is and is not verified.
- `GO-LIVE-RUNBOOK.md` — staged production deployment, cutover and rollback.
- `SECURITY-ACCEPTANCE-MATRIX.md` — required authorization tests.
- `RELEASE-CHECKLIST.md` — release gate checklist.
- `MIND-COMPASS-V20.3-20.7-IMPLEMENTATION-SPEC.md` — approved next feature direction.
- `TEST-REPORT-V20.2.md` — baseline and 18 December 2026 compatibility recheck results.
- `supabase/config.toml` — explicit JWT verification settings for authenticated Edge Functions.
- `tests/v202-compatibility-hardening.js` — CDN pin, CORS and JWT configuration regression checks.
- `supabase/`, `MIGRATION-*.sql`, `schema.sql` — source migrations and functions; review migration history before applying.
- `tests/` — static and simulation tests included in baseline.

**Important:** This is a launch handoff package, not a deployed production release. V20.3–V20.7 are specifications, not implemented features. Live Supabase, hosting, DNS, OAuth, email and AI provider actions remain unperformed.

## V21.0 Composer Reset
- `CHANGELOG-V21.0-COMPOSER-RESET.md` — scope and preserved integrations.
- `DEPLOY-V21.0-COMPOSER-RESET.md` — complete replacement and smoke-test instructions.
- `TEST-REPORT-V21.0-COMPOSER-RESET.md` — verification boundary.
- `tests/v210-composer-reset.js` — Composer-specific regression checks.
