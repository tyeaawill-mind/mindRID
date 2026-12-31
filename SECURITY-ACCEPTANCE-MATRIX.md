# mindRID Security Acceptance Matrix

Run these tests against staging with separate real test accounts and API sessions. Record request, role, expected result, actual result and evidence. Do not rely only on SQL Editor tests as postgres.

| Resource / action | Anonymous | Owner | Selected recipient | Unrelated user | Blocked user | Deactivated user |
|---|---|---|---|---|---|---|
| Public Whisper | Read only if public | Read/write own | Read | Read | Per block policy; verify no interaction leakage | Hidden or policy-defined |
| Private Whisper | Deny | Read/write own | Only if explicitly selected | Deny | Deny | Deny |
| Whisper media | Same visibility as parent Whisper | Own media | Only with parent access | Deny | Deny | Deny |
| Comments/reactions/tags | Only if parent is public | Manage own where allowed | Only with parent access | Deny on private parent | Deny on blocked relationship | Deny where account inactive |
| Private profile fields | Deny | Own fields only | Only explicit disclosure | Deny | Deny | Deny |
| Messages/conversations | Deny | Participant only | Participant only | Deny | Deny | Deny |
| Saves/history | Deny | Own only | Deny | Deny | Deny | Deny |
| Reports/moderation data | Deny | Own submission status only if intended | Deny | Deny | Deny | Deny |
| Circle membership | Public metadata only if intended | Own membership/owner actions | Member-only | Deny private Circle | Deny as configured | Deny |

## Required adversarial cases

1. Change user IDs in URLs, request bodies, RPC arguments and query filters.
2. Call helper RPCs directly with a forged viewer UUID.
3. Fetch private content via media object path, comments, reactions, tags, search, notifications, counts and shared links.
4. Attempt to join invite-only/private Circles without an invitation.
5. Attempt to update another participant's connection state or protected columns.
6. Attempt to update profile identity, deactivation, moderation and security fields.
7. Attempt to read or mutate another user's Compass document.
8. Attempt account deletion with missing confirmation, invalid/absent MFA, storage failure, auth deletion failure and retry.
9. Confirm blocked/deactivated accounts cannot continue through stale sessions or secondary endpoints.
10. Inspect browser bundles, source maps, network requests and logs for privileged keys or private AI payloads.

## Evidence required for sign-off

- Complete current table/column grants, RLS policies, function definitions/ACLs, triggers, constraints and Storage policies.
- Automated API-level results for anon and at least two authenticated users.
- Browser network traces for public/private/recipient cases.
- Account deletion and restore-drill evidence.
- Signed list of residual risks and accepted exceptions.
