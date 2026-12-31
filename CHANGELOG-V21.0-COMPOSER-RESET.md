# mindRID V21.0 — Composer Reset

## Purpose
Replace the V20.2 Composer experience with a more assertive, direct and self-assured writing environment, without arrogance, pressure or unnecessary complexity.

## New interaction direction
- Lead with the writing action: **Put it into words.**
- Prompt: **What needs to be said?**
- Guidance: **Say it straight. It doesn’t need to be polished.**
- Assurance: **Your words. Your call.**
- Keep the primary action as **Whisper**.
- Put identity and audience in two explicit, compact controls.
- Keep feeling, topic, tone and location under **Add context**; none is required to publish.
- Keep media attachment and preview selection available without making them the visual focus.
- Keep selected-recipient suggestions and visibility gating.
- Preserve OpenStreetMap attribution.
- Refine desktop and mobile layout, focus states and tap targets.

## Compatibility preserved
The redesign retains the existing Composer integration points and data flow: `whisperText`, `identity`, `visibility`, `recipientBox`, `recipientNames`, mention suggestions, the `whisper` media picker, tag controls, location search, `data-action="save"`, and `data-action="use-location"`. Existing `save()`, `collectTags()`, `bindComposer()`, `bindMediaPicker()` and recipient resolution continue to own behavior.

No database schema, RLS policy, Supabase Edge Function, Compass document format, account, or storage migration is introduced by this Composer reset.

## Cache bust
`index.html` now loads `app.js` and `styles.css` with `20261230-v21.0-composer-reset` cache keys.

## Verification
- `node --check app.js` — passed.
- All JavaScript regression tests — passed.
- Both account-deletion static/simulation suites — passed.
- ZIP integrity — passed.

These are source/static/simulation checks. They do not prove live Supabase, browser, iOS/Android, upload, or production-host behavior.
