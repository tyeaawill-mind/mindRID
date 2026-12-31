# Deploy V21.0 Composer Reset

## Package scope
This is a full website-source replacement package based on the latest available V20.2 compatibility-hardened source. It changes the Composer experience and cache keys. It does not deploy anything or apply database changes.

## Replacement
1. Back up the current website repository and hosting deployment.
2. Extract this ZIP.
3. Upload the **contents** of `mindRID-V21.0-COMPOSER-RESET/` to the existing website repository root, replacing matching files.
4. Preserve the existing Supabase project and its current database. **Do not run a SQL migration for this Composer reset.**
5. Commit and deploy through the existing hosting workflow.
6. Hard-refresh the website or clear its cached site data.

## Smoke test after deployment
- Desktop: open Home, verify the new Composer hierarchy, type and publish a test Whisper.
- Mobile: open Home, open the Composer modal, verify it fits the screen and the publish control remains reachable.
- Attach one image and one video/audio file separately; confirm preview and removal behavior.
- Change identity between Anonymous and Me; verify displayed identity on a second account.
- Test Everyone, People I choose and Only me using separate signed-in accounts. Stop deployment if private/selected visibility is wrong.
- Confirm Add context remains optional; test feeling, topic, tone and manually selected location.
- Test mention suggestions and selected-recipient search.
- Check browser console, network failures, keyboard focus and small-screen overflow.

## Rollback
Restore the backed-up previous website files and prior `index.html` cache keys through the normal repository deployment workflow. No database rollback is required because this package introduces no database migration.

## Boundary
Static tests passed in the package build. Live hosting, real Supabase sessions, privacy/RLS behavior, mobile browser behavior and production upload flows still require the smoke test above.
