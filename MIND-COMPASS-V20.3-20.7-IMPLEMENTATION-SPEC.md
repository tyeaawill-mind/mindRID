# Mind Compass V20.3–V20.7 — Implementation Specification

**Status:** Approved direction; detailed implementation and production deployment not yet approved or completed.

## Product invariants

- Preserve Mind Compass: **Discover → Develop → Remember**.
- Preserve mindRID's core loop: **Express → Encounter → Develop → Preserve → Return**.
- User owns the reflection and defines what counts as progress or success.
- Individual journey is default; collaboration is optional and permission-based.
- Original Whispers are immutable historical records unless their owner edits/deletes them under normal product rules. AI suggestions remain separate.
- No intelligence/worth scores, coercive progression, streak pressure, autoplay or forced completion.
- Private content remains private when linked to public content. A link does not grant access.

## V20.3 — Reflection Graph

Represent explicit relationships between Whispers/reflections. Initial relationship types: Supports, Challenges, Extends, Contrasts, Explains, Applies, Questions, Inspired by, Revises, Synthesises, Leads to, Evidence for.

Each edge stores: source reflection ID, target reflection ID, relationship type, creator, optional note, visibility, consent state, created/updated timestamps, provenance and deletion state.

Visibility modes: private personal link; consent-based shared development; public link between public content. Private content is never revealed by graph traversal, previews, counts or search to unauthorized users. A public user may link to another person's public Whisper without exposing their own private reflection.

Acceptance: create/edit/remove links; graph traversal respects RLS at every node and edge; blocked/deactivated users handled; no inference leaks through counts or previews; links survive source deletion as safe tombstones or are removed according to a documented policy.

## V20.4 — Development Journey

Journey stages: Intention → Expected Result → Approaches → Experiment/Action → Observation → Outcome → Evolution.

Users can pause, revise, fork, abandon or preserve a journey. The expected result and success criteria are user-defined and editable with history. Collaborative journeys require explicit invitation and scoped permissions. AI may suggest approaches but cannot mark success or alter a user's stated intent.

Acceptance: create a private journey; connect own/public reflections without exposing private nodes; add approach/action/observation/outcome; revise expectation; export/delete journey; optional collaboration cannot override owner controls.

## V20.5 — Progress and milestones

Development states are descriptive, not quality rankings: Seed, Connected, Examined, Developed, Tested, Applied, Evolved, Preserved. They are not mandatory sequential levels. Users may define milestones. Suggested milestones: meaningful connection, opposing perspective encountered, assumption examined, new question discovered, experiment completed, belief revised, useful outcome documented, new reflection created.

Acceptance: state changes are explainable and user-controlled; no public leaderboard or comparative score; progress can be hidden; no streak/guilt prompts; journey can remain unfinished indefinitely.

## V20.6 — AI Intelligence

AI functions: Connection Intelligence, Perspective Intelligence, Development Intelligence, Journey Intelligence, Outcome Intelligence, Evolution Intelligence.

AI outputs must distinguish sourced facts, retrieved source material, hypotheses, suggestions and user-authored opinions. Show source/provenance where factual claims are made. Preserve original text and store AI output separately. External processing of private content requires explicit, request-specific informed consent. AI can be disabled without breaking non-AI Compass functions.

Local Ollama on a user's desktop is development-only. Production use requires a secured server-side model host or approved provider, authentication, quotas, abuse controls, monitoring, retention rules and cost ceiling. Never expose Ollama port 11434 publicly.

Acceptance: consent denial prevents external request; provider failure falls back gracefully; no private payload in logs; user can inspect/delete AI-derived artifacts; rate and spend limits enforced; prompt injection from linked Whispers is treated as untrusted content.

## V20.7 — Nature & Value Pathways

Optional exploration categories: biodiversity, agriculture, water, energy, circular economy, natural resources, ecosystem services and sustainable livelihoods. Users may turn a reflection into a voluntary research/community/product/service project. Possible value pathways: knowledge contribution, collaborative project, value creation, transparent benefit recognition or potential compensation.

No promise of income, ownership transfer or reward. Terms, contributor credit, IP, licensing, consent, benefit allocation and dispute handling must be explicit before a project collects money or commercializes work.

Acceptance: pathways are optional; no economic claims without evidence; contributors control participation; attribution and permissions visible; project data can be exported/deleted under published terms.

## Cross-cutting architecture

- Keep user identity and authorization in Supabase Auth and database policies.
- Store graph/journey data in normalized tables with explicit ownership and RLS; avoid expanding one opaque JSON document into a shared multi-user authorization model.
- Enforce permissions in database/server code, not only client UI.
- Add indexes for graph traversal and owner/time queries; use pagination and bounded traversal.
- Maintain audit events for consent, collaboration, visibility changes and AI requests without logging private content.
- Define retention/deletion behavior for graph edges, journey artifacts, AI outputs and collaborator copies.
- Feature flags: off by default until staging acceptance passes.
