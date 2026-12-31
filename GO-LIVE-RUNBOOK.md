# mindRID Production Go-Live Runbook

## 0. Release principle

Preserve the approved product: thought-first, **Less social, more personal**. Product loop: Express → Encounter → Develop → Preserve → Return. Mind Compass remains Discover → Develop → Remember. No feature is production-ready merely because it exists in source or passes a static test.

## 1. Freeze and back up

- Freeze the current production branch and tag the exact current live commit.
- Download a full Supabase database backup and export schema, grants, RLS policies, function definitions/ACLs, triggers, constraints and storage policies.
- Record current DNS, hosting build settings, environment variables, OAuth redirect URLs, email templates and Storage bucket settings.
- Create isolated staging hosting and Supabase environments. Never test migrations against production first.
- Keep service-role and provider secrets out of source control, browser code, build-time public variables, screenshots and logs.

## 2. Resolve P0 security gates

Use the access matrix in `SECURITY-ACCEPTANCE-MATRIX.md`. At minimum verify:

- Anonymous users can see only intended public data.
- Owners, selected recipients, Circle members, blocked users and deactivated users receive exactly the intended access.
- Profiles expose no private/security fields through broad row reads.
- Profile edits cannot alter account IDs, role/security flags or other protected fields.
- Private Whisper content cannot leak through media, comments, reactions, tags, counts, search, notifications, links or exports.
- Circle joins enforce public/invite-only/private rules server-side.
- Conversation membership checks use trusted `auth.uid()` and cannot be forged through RPC arguments.
- Connection transitions cannot be forged by either participant.
- SECURITY DEFINER functions have reviewed bodies, safe object resolution and minimum EXECUTE grants.
- Service-role keys exist only in trusted server environments.

The 27 October 2026 security plan is review-only and based on supplied exports, not a live connection. Re-export the current schema and policies before preparing executable remediation SQL. Do not apply the older proposed SQL blindly.

## 3. Database migration sequence

- Compare staging schema to `schema.sql` and every migration in this package. Establish which migrations have already run; do not replay blindly.
- Apply one reviewed migration at a time to staging with a rollback script and backup.
- Test signup, login, OAuth (if enabled), profile create/edit, Whisper create/edit/delete, media CRUD, recipient access, follow/block/report, messages, notifications, saves, Compass sync and account deletion.
- Verify migrations are idempotent where intended and do not depend on an unreviewed production-only state.
- V20.2 Compass migration is not executed by this package. Review it before staging execution.

## 4. Edge Functions and AI

- Deploy only from the reviewed source tree to staging first.
- Keep JWT verification enabled for authenticated user functions.
- Configure exact allowed origins; do not use wildcard CORS for authenticated operations.
- Use platform/distributed rate limits, not only per-isolate in-memory throttling.
- Add provider timeouts, request size limits, concurrency limits, daily/user quotas, cost alerts, retry/backoff and provider-failure handling.
- Do not send private Whisper/Profile/Circle content to external AI unless the user explicitly requests that specific processing after clear disclosure.
- Ollama on a personal Windows PC is a development-only local service. A hosted Supabase Edge Function cannot reach `127.0.0.1` on the user's PC. Never expose Ollama port 11434 to the public internet. A production local-model service requires a separately secured, monitored server-side deployment and threat review.
- Label AI output as generated assistance; preserve the original Whisper and show sources/provenance for retrieved material.

## 5. Web hosting and DNS

- Build from the exact release commit in staging.
- Verify HTTPS, canonical domain, redirects, `CNAME`, sitemap, robots, manifest, icons, cache-busting and error pages.
- Confirm Supabase Auth site URL and every redirect allowlist entry match the deployed domains.
- Verify email delivery, password reset, OAuth callback, logout, inactivity handling and account recovery.
- Run desktop/tablet/mobile browser tests and real iOS/Android device tests.
- Use a low-risk canary or pilot cohort before general availability.

## 6. Release gates

### P0 — must pass before any public launch
- RLS and grants security matrix passes using real anon and authenticated API sessions.
- Public/private/selected-recipient content isolation passes, including media and secondary data paths.
- Signup/login/password recovery/logout and account deletion pass end-to-end.
- No service-role or AI provider secret in client bundle/source maps.
- No critical/high unresolved security findings.
- Backups and restore drill verified.
- Core journeys work on mobile and desktop with no blocking errors.
- Monitoring, error reporting, abuse reporting and incident contact path are active.

### P1 — must pass before broad launch
- Load/performance test, accessibility review, rate-limit/abuse tests.
- Notification delivery and preferences verified.
- Data export, deletion, retention and privacy disclosures verified.
- Moderation queue and escalation process operational.
- AI consent, quota, cost control, provider failure and opt-out verified if AI is enabled.

### Feature-specific hold
- V20.3–V20.7 must not be advertised as available until implemented, reviewed, tested and deployed separately.
- Scheduling, rich-text editing, PDF upload, conflict-free multi-device sync and complete local-cache purge are documented as absent from V20.2.

## 7. Cutover

- Approve exact release commit, migration list and environment variables.
- Take a final backup and record current deployment ID.
- Apply approved production migrations in the documented order.
- Deploy static site and server functions.
- Run smoke tests immediately: landing, auth, create Whisper, public visibility, private visibility, media, reply, message, Compass save/load, report/block, logout/recovery.
- Watch error rates, auth failures, database latency, Edge Function errors, provider spend and abuse reports.
- Keep rollback owner and decision threshold available during the release window.

## 8. Rollback

- Static site: redeploy the last known-good immutable build.
- Edge Functions: redeploy the last known-good function version and restore prior secrets/config values.
- Database: prefer forward-fix for additive migrations. Use a reverse migration only if specifically tested and data-safe. Restore from backup only under an approved recovery decision because it can discard new user data.
- DNS: revert only if the prior hosting endpoint is healthy and TLS is valid.
- Communicate incident, preserve logs, suspend risky feature flags and verify core read/write paths after rollback.

## 9. Owner inputs required for actual deployment

The package cannot deploy itself. The project owner or authorized operator must provide access through the relevant connected services or execute the documented steps: repository, hosting provider, Supabase project, DNS/domain, email/OAuth providers and any AI provider. Never paste service-role keys or passwords into chat.
