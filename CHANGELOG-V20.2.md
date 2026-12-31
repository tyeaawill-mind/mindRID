# V20.2 changelog
- Simplified Composer: writing, attachment, identity, audience and publish remain visible; contextual metadata is collapsed under More options.
- Clarified context metadata is optional.
- Added owner-only Supabase storage for Mind Compass documents with local fallback.
- Hardened AI Edge Function with Supabase Auth token verification, origin restriction, input limits and per-isolate throttling.
- No live migration or Edge Function deployment performed.


## Compatibility hardening (recheck)
- Pinned the browser Supabase JS UMD bundle to 2.120.1 rather than following the moving `@2` CDN alias.
- Added exact-origin multi-origin CORS support for the canonical and `www` domains; legacy `MINDRID_ALLOWED_ORIGIN` remains supported.
- Added explicit Supabase Edge Function JWT verification configuration for `mind-compass-assist` and `delete-account`.
- These are source-level fixes; live staging validation is still required.
