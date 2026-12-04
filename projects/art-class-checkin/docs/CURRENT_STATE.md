# Art Class Check-In assessment

Assessed December 4, 2026. The baseline is `DifferanceLabs/differancelabs`, branch `feat/art-class-checkin`, commit `9b919f21dd1ca7a40002b36dcec3483ba37c7670`. The review branch starts there. The product requirements are preserved in the [master specification](ARTISAN_HOLLOW_VISION.md).

## Which application to extend

| Evidence | Finding |
| --- | --- |
| Git source | The app, its lockfile, CI, server adapters, migration runner, integration tests and staff PWA are under `projects/art-class-checkin`. The canonical checkout was three commits behind its remote branch. The November patches are included in the review base. |
| Other trees | Remote `main` at `a9e5644` contains the launcher and lacks this app. The historical `artison-hallow-mvp` branch contains `projects/artison-hallow`. The separate `DifferanceLabs/artisan-hollow` repository describes a public preopening studio and booking site. Any future customer-facing integration needs an explicit data and authentication mapping. This change is scoped to the check-in app. |
| Hosting record | The September 5 proof-of-concept record identifies the Git-connected Vercel project `art-class-checkin-poc`, the app root above, and branch-scoped Preview variables for the fictional Supabase project `art-class-checkin-demo`. The proposed live URL and live student database were awaiting approval. [Hosting record](../PROOF-OF-CONCEPT.md) |
| Most recent operational evidence reviewed | November 2's saved patch note records an earlier hosted session HTTP 503. The November 2 workflow on the selected base passed against its isolated CI database. Current hosted availability, provider settings, storage policies and commercial hosting eligibility still need a release-specific check. [Patch note](../SECURITY-PATCH-2026-11-02.md) · [Baseline CI run](https://github.com/DifferanceLabs/differancelabs/actions/runs/41483360084) |

## Existing implementation and gaps

| Area | Existing behavior on the base | Expansion work |
| --- | --- | --- |
| Staff class day | Today, Students, Classes and History cover class definitions, roster membership, dated sessions, arrivals, absences, manual Paid status, physical release, paper reconciliation, corrections, printable backups and CSV history. Dated snapshots survive edits. | Add recurrence, enrollment limits, instructors' assignments, age and supervision policies, permission windows, waitlists, notifications and class-level materials. Keep the instructor's project off the check-in form. |
| Student safety | A student carries guardian and emergency contact text and a safety note. Each adult has a separate record. A per-child permission is approved or revoked with an audit trail. Staff choose the adult and verification method at handoff. The database locks and checks present status, current approval and attendance version. | Establish verified guardian relationships, scoped emergency/medical access, consents and time-limited pickup. A self-service pickup request needs its own review state before an employee records the handoff. |
| Customer identity | Students and pickup adults had independent UUIDs. The baseline had no household, customer account or guest model. A guardian name or shared phone cannot establish identity or custody. | This increment adds person identities, staff lookup and explicit household creation. Verified account claims, reviewed duplicate resolution, relationship changes and self-service access follow. |
| Kiosk and online | The installed PWA, device code sign-in and role-based bootstrap serve staff. The separate class-day simulation uses fictional per-tab state. | Build distinct customer sessions, household-scoped reads and a public catalog. Include idle timeout, finish, history/cache isolation and a staff queue for requests. |
| Creation Station and operations | Session rosters and attendance are class-specific. The simulation demonstrates operations such as a practice outbox and closing tasks. | Add a master catalog, prepared kits and replenishment, workstation/seat capacity, walk-ins, advance reservations, holds and fulfillment. Include accompanying caregivers in seat counts. |
| Commerce and reporting | Paid is a manual per-student, per-session confirmation with a separate version. Staff can print or export attendance and recorded payments. | Add studio orders, Square payment/refund references, an append-only pass ledger, guest sharing and membership allocations. Report cash, outstanding entitlements and fulfilled visits separately. |
| Publishing and growth | The live-capable code generates operational roster and reference PDFs. Sample artwork exists within the training simulation. | Version project content and rights-cleared media for a digital lookbook, print lookbooks, laminated guides and **The Hollow**. Add editions, distribution and attributable QR events. Private My Creations and recurring memberships come later. |

## Technical baseline

- React 19, TypeScript, Vite and a Hono API run on Node 24. Vercel uses the Web Request handler in `api/index.ts`. Netlify has a separate adapter and explicit client-route rewrites. The package defines two TypeScript checks, Vitest, Playwright and a build. It defines no lint script. [Package scripts](../package.json)
- Supabase hosts PostgreSQL and the private reference-photo bucket. The server checks database UUID and operating mode. The private `art_checkin` schema owns profile, permission, class, session, roster, event, operation, print snapshot, environment and authentication tables. Its migration ledger records checksums. The four staff views share a bootstrap response containing the staff directory and sensitive student fields. Customer clients will require different projections. [Baseline migration](../supabase/migrations/001_art_checkin.sql)
- Differance Labs Google sign-in and the signed, expiring launch exchange establish an opaque staff cookie. The database rechecks the active app and current grant on private operations. The server enforces same-origin writes and session-bound CSRF. RLS, revoked direct table access, restricted RPC execution and server-proxied photos cover the data layer. The service worker caches the static shell. [Staff authentication and privacy](../README.md#authentication-and-privacy)
- The initial lockfile audit flagged two moderate dependency entries on the Hono request path. This increment updates Hono to 4.13.23 and its Node adapter to 2.1.11. The locked audit then reported zero vulnerabilities.

## Verification and open work

| Evidence on fictional data | Outcome |
| --- | --- |
| Baseline | Five launcher regressions, 29 application tests, TypeScript, build, 12 phone/tablet class workflows and nine class-day simulation checks passed locally. |
| Populated schema upgrade | Before and after migration 002, sorted full-row fingerprints matched for 16 students, 28 adults, 32 permissions, 12 dated sessions, 182 roster entries and 86 audit events. The migration created 44 people and zero households. |
| Candidate | The regression suite exercises both staff roles, authorization revocation, child-specific release, independent household membership, atomic creation and retry, limited search results and encrypted recovery across schema versions. The customer browser workflow covers creation, search, selection across searches, reload, sign-out and a staff-only return visit. See the exact checks in the [roadmap](IMPLEMENTATION_ROADMAP.md#verification). |
| Still open | Owner review, real-device shared-kiosk testing, production configuration and commercial release approval. Verified customer login, online household access, a kiosk and Square transactions belong to later increments. |
