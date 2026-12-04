# Studio architecture and data model

Studio Desk, Studio Kiosk and Online Studio will share the app's PostgreSQL backend. The Desk remains the only operational interface in this increment. It retains the class-day entry point, existing staff permissions and dated attendance history.

## Person and household identity

| Record | Source of truth and cardinality |
| --- | --- |
| `art_checkin.people` | Stable studio UUID for a person. Optional unique foreign keys identify an existing student and/or pickup adult. A standalone person holds a display name and an optional phone. Class-linked names and adult phone numbers come from their current source records at read time. The student's guardian phone stays with the student contact record. |
| `art_checkin.households` and `household_members` | Named groups with explicit person memberships. The composite key makes each person unique within one household. A person may belong to zero, one or several households. Membership carries no login, guardian, pickup, financial or marketing privileges. |
| `students`, `adults`, `permissions` | The class application owns enrollment contacts and child/adult pickup decisions. Authorization is per child, including where siblings share the same adult. |
| `class_sessions`, `roster`, `events`, `operations` | The existing staff workflow owns actual attendance, release snapshots, corrections, idempotency and audit events. New customer and household records reuse the operation and event tables. |

Migration 002 installs insert triggers and fills the person links for existing class records in one migration transaction. Each source record receives one identity. Existing UUIDs, names, contact details, grants, release authorizations and attendance snapshots stay in their original tables. Matching names, contact text or UUIDs across the student and adult tables never merge people automatically. Manual reconciliation will require verified evidence and an auditable decision before customer accounts can claim those identities.

A staff search posts the term in the request body, enforces the same session, origin and CSRF checks as other private POSTs, and returns up to 25 profiles. Each result contains a person ID, name, optional personal phone, class record indicators and household names. Queries can match name fragments and formatted phone digits. A one-character name matches exactly. Names and search results live only in component memory. A private bootstrap with schema version 2 enables the Customers tab. A version 1 database retains the original class navigation.

The two new write actions require a current app administrator in PostgreSQL. The administrator can create an individual or explicitly select the people in a new household. The membership set, audit event and replay result commit as one operation. A retry with an identical actor, operation ID and payload returns the first result. All three tables have RLS enabled and direct grants revoked. Only the server role can call the new public RPCs, and each call also requires a valid staff session. [Migration 002](../supabase/migrations/002_studio_customers.sql)

## Boundaries for the next increments

| Interface or domain | Required boundary |
| --- | --- |
| Studio Desk | Current staff grants govern roster, directory and exports. Before introducing wider roles, scope instructor reads to assigned sessions and keep custody, emergency and medical fields in restricted projections. |
| Studio Kiosk | Use a customer-only origin or equally isolated session context, a verified customer principal and household-scoped RPCs. The kiosk can send a pickup request with its own status. Only the employee handoff command may set the roster to Released. Provide idle expiry, explicit finish, cart clearing, back/forward navigation tests and two-household isolation before showing private data. |
| Online Studio | Anonymous browsing uses a published catalog projection. Account access must bind verified identity to a person and explicit household authority. A purchase, household membership and newsletter consent each have independent records. The existing public preopening site needs a deliberate integration decision ahead of online registration. |
| Catalog and inventory | Use one permanent project ID and versioned media/instructions across catalog, lookbook and guides. Prepared kits have ready, held, in-use and return-to-service states. Derive availability from actual state and holds. Later component inventories can extend the kit model. |
| Commerce and visits | Link order, provider payment, entitlement event, reservation, visit and fulfillment records with separate IDs. Hold and redeem passes in database transactions. Enforce seat and kit limits in the same reservation/check-in transaction, including caregivers and cleanup buffers. |
| Publishing and reporting | Published editions pin approved project/guide versions and media permissions. QR destinations stay stable. Record scans, registrations, enrollments, visits and purchases as distinct events. Private art requires separate publication consent. |

## Migration, recovery and release

1. Use the app-relative migration runner in the designated fictional environment. It verifies the database identity and prior migration checksums. Review the backfill row counts and compare existing class, permission and audit records before and after. Transactional trigger installation briefly locks the two source tables, so measure on representative volumes before any live rollout.
2. Verify name/phone lookup, standalone customers, two-person households, denied staff writes and a real staff-supervised class handoff. Run an encrypted backup and an empty-database recovery. Version 2 archives preserve person IDs and household memberships. Version 1 archives can restore into the upgraded schema, which generates identities for their legacy records. Recovery uses a separate database and requires independent staff access review.
3. The old application can continue using its class routes against the additive schema. For an application rollback, redeploy compatible staff code and retain the version 2 backup tools and database. Preserve new customer and household records. A data recovery uses the separate verified archive and recovery procedure. [Deployment and recovery guide](../TEST-AND-DEPLOY.md)
4. This delivery ends at a feature-branch PR. Production schema application, real customer data, live Square payments and production publication require their respective approvals. A separate deployment check must confirm runtime identity, service availability and restricted access in its intended environment.
