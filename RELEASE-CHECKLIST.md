# mindRID Release Checklist

## Before staging
- [ ] Confirm exact source commit and clean working tree.
- [ ] Confirm staging Supabase project and hosting target.
- [ ] Backup/export current schema, grants, policies, functions and Storage config.
- [ ] Reconcile migration history; no blind replay.
- [ ] Configure secrets only in provider secret stores.

## Staging verification
- [ ] Signup, login, logout, reset password, OAuth (if enabled).
- [ ] Profile creation/edit and protected-field denial.
- [ ] Public, private and selected-recipient Whisper access.
- [ ] Media upload/view/delete and parent visibility enforcement.
- [ ] Reply, reaction, Memory, follow/unfollow, block, report.
- [ ] Messages and conversation membership.
- [ ] Notifications and privacy preferences.
- [ ] Circle public/private/invitation flows.
- [ ] Account deletion, MFA gate, Storage cleanup and retry behavior.
- [ ] Mind Compass local save, remote save, reload, account isolation and failure fallback.
- [ ] AI consent, provider error, quota, rate limit, logging and opt-out (if enabled).
- [ ] Desktop/tablet/mobile, iOS/Android, keyboard, screen reader and reduced-motion checks.
- [ ] Performance/load, abuse/rate-limit and backup restore drill.

## Production approval
- [ ] All P0 gates in GO-LIVE-RUNBOOK pass.
- [ ] No unresolved critical/high security issue.
- [ ] Migration and rollback plans reviewed by operator.
- [ ] Privacy policy, terms, community rules, moderation and contact channels published.
- [ ] Monitoring/alerts and incident owner active.
- [ ] Owner approves exact release commit and production change window.

## After release
- [ ] Run smoke tests and verify core user journeys.
- [ ] Monitor errors, latency, auth, database, storage, Edge Functions and AI spend.
- [ ] Review abuse reports and moderation queue.
- [ ] Record deployment ID, migration versions and any incidents.
