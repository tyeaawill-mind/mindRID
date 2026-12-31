# V20.2 test report

## Passed in build environment
- JavaScript syntax check (`node --check app.js`)
- Composer simplification / Supabase sync / Edge Function static contract test
- V20.1 Mind Compass product and privacy contract test (updated for V20.2 cache version)
- V20.0 Mind Compass compatibility contract test
- V18.2, V18.3 and V18.4 regression tests
- General audit smoke test
- Account-deletion static audit and simulation suite
- ZIP integrity check after packaging

## Not performed
- Live Supabase migration or authenticated database integration
- Edge Function deployment or real Gemini API request
- Distributed rate-limit verification
- Browser visual QA, iOS/Android device QA, multi-device concurrency test

## Known limitations
- Cloud sync uses one JSON document per account and last-write-wins; concurrent edits from multiple devices can overwrite one another.
- If cloud sync is unavailable, the browser copy remains available, but the latest local changes may not reach another device.
- Existing local Compass data is not deleted automatically from the browser after account deletion.
- Scheduling, rich text editing and PDF upload are not included in this release.


## Compatibility recheck — 18 December 2026
- Re-ran `node --check app.js` with Node 22.16.0: passed.
- Re-ran all JavaScript tests, including `v202-compatibility-hardening.js`: passed.
- Re-ran both MJS account-deletion static/simulation suites: passed.
- ZIP archive integrity: passed after repackaging.
- Edge Function Deno type-check: not run (Deno unavailable).
- Live Supabase/provider/browser/device tests: not run.
