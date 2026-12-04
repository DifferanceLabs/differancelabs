# Artisan Hollow — Studio Management Platform Expansion

## 1. Project context

Expand the existing Art School Desk / Art Class Check-in application into a comprehensive studio management and point-of-sale platform for **Artisan Hollow Art Studio**, a physical, in-person commercial art studio.

Existing project references to verify:

- Repository: DifferanceLabs/differancelabs
- Project directory: projects/art-class-checkin
- Previous feature branch: feat/art-class-checkin
- Previous Vercel project: art-class-checkin-poc
- Previous Supabase project: art-class-checkin-demo

Inspect the current repository, branches, database schema, authentication, deployment configuration and existing functionality before making changes. These references may have changed since previous development.

Do not unnecessarily rebuild existing functionality. Preserve and extend the existing application, particularly student check-in, guardian management, authorized pickup and security controls.

The application should ultimately become the **Artisan Hollow Studio Platform**.

Square will handle payment processing. Artisan Hollow will manage the customer experience, studio operations, reservations, inventory, project entitlements, classes and business logic.

## 2. Product vision

Artisan Hollow will offer two equally important business experiences:

### Instructor-led art classes

Structured classes where the instructor determines the project, curriculum and required materials.

Potential offerings include:

- Little artists
- Homeschool classes
- After-school classes
- Adult classes
- Seasonal workshops
- Camps
- Birthday parties
- Special events

### Creation Station / Open Studio

A self-guided art studio experience similar to a paint-your-own-pottery business, but offering a variety of art and craft projects.

Customers can:

- Walk in or make a reservation.
- Browse available projects.
- Select one or more projects.
- Receive prepared project kits.
- Complete projects on the premises at their own pace.
- Take their finished artwork home.
- Purchase discounted project packs for future visits.
- Share purchased project passes with family and guests.

The experience should be welcoming, tactile, creative and largely screen-free once customers begin working on their projects.

Technology should simplify the experience rather than become the experience.

## 3. Application architecture

Maintain one shared backend and three distinct user-facing interfaces.

### A. Studio Desk — Staff application

The employee-facing POS and operational management system.

Primary navigation should include:

- Studio dashboard
- Check-in
- Student pickup
- New sale
- Classes
- Creation Station
- Reservations
- Customers
- Project catalog
- Inventory
- Studio floor
- Publishing
- Reports
- Administration

### B. Studio Kiosk — Customer-facing tablet

A shared tablet located inside the physical studio.

Support:

- Customer sign-in
- Account registration
- Class check-in
- Student pickup requests
- Creation Station check-in
- Browsing available projects
- Browsing upcoming classes
- Selecting projects
- Purchasing project passes
- Viewing available project pass balances
- Membership registration
- Newsletter subscriptions
- Making reservations
- Potential Square payment integration

The customer kiosk should not expose staff functionality or sensitive information belonging to other customers.

### C. Online Studio — Customer web application

Reuse customer-facing components from the kiosk where practical.

Support:

- Account registration and authentication
- Household management
- Project browsing
- Class browsing and enrollment
- Project pass purchases
- Membership management
- Reservation booking
- Viewing upcoming visits
- Viewing purchase history
- Viewing project pass balances
- Newsletter subscriptions
- Optional personal artwork portfolio

Do not require customers to download a native application.

Use responsive web architecture that works across phones, tablets and computers.

## 4. Unified customer accounts

Create a shared customer and household model across instructor-led classes, Creation Station, memberships and commerce.

The system should distinguish between:

- Individual people
- Account owners
- Household members
- Participants
- Children
- Parents and legal guardians
- Authorized pickup persons
- Emergency contacts
- Purchasers
- Guests

Do not assume that someone purchasing a class or project automatically has guardianship or pickup authorization.

Support:

- Multiple adults and children per household
- Individuals without households
- Multiple guardians associated with a child
- Temporary and permanent pickup authorization
- Household project pass sharing
- Guest participants
- Customer contact information
- Communication preferences
- Waivers and consent records
- Relevant allergies and medical notes
- Customer activity history
- Purchase history
- Upcoming reservations
- Completed projects

Staff should be able to quickly locate a returning customer by name, phone number or another appropriate identifier.

Name-only lookup may be sufficient for staff-assisted transactions when identity is reasonably established. Customer self-service access must use appropriate authentication or verification.

Avoid creating duplicate accounts when a family participates in multiple parts of the business.

## 5. Instructor-led classes

Preserve instructor-led classes as a first-class business module, distinct from Creation Station.

Support:

- Class definitions
- Individual class sessions
- Recurring class schedules
- Instructors
- Age ranges
- Enrollment limits
- Enrollment and registration
- Payment status
- Attendance
- Class rosters
- Assigned curriculum and projects
- Materials requirements
- Classroom assignments
- Waitlists
- Cancellations
- Guardian consent
- Supervision requirements

The instructor determines the project. Customers should not have to choose a project when checking into a scheduled class.

### Class check-in workflow

1. Parent or participant arrives.
2. Locate or authenticate the customer.
3. Display relevant scheduled classes and enrolled students.
4. Confirm the student attending.
5. Confirm pickup arrangements where applicable.
6. Record attendance.
7. Notify the instructor.
8. Complete the check-in.

This should be a substantially simpler workflow than Creation Station check-in.

### Guardian and student safety

Preserve and improve the original application's guardian and pickup functionality.

Support:

- Legal guardian relationships
- Authorized pickup persons
- One-time pickup authorization
- Recurring pickup authorization
- Restricted pickup permissions
- Emergency contacts
- Relevant medical information
- Waivers
- Attendance records
- Drop-off and pickup timestamps
- Staff identity associated with student release

Some classes may require caregivers to remain on-site. Others may permit drop-off.

Make these supervision policies configurable by class, age group and experience type.

### Student pickup workflow

Support QR-based pickup verification where practical, as well as employee-assisted verification.

A pickup request initiated through the kiosk must not automatically mark a child as released.

Required workflow:

1. Guardian or pickup person arrives.
2. Identify the student and pickup person.
3. Verify that the person is authorized.
4. Notify the appropriate instructor or employee.
5. Employee confirms the physical handoff.
6. Record the student checkout and responsible employee.

Unauthorized or unverified pickup requests must be routed to staff for review.

Maintain an appropriate audit trail. Sensitive student information must only be available to authorized personnel.

## 6. Creation Station project catalog

Create a comprehensive project catalog for self-guided art projects.

Each project should have a permanent project identifier, such as AH-001.

A project record should support:

- Project name
- Short description
- Full description
- Category
- Cover image
- Additional images
- Inspirational examples
- Optional instructional video
- Recommended age range
- Difficulty
- Estimated completion time
- Required materials
- Consumable materials
- Reusable tools
- Instructions
- Step-by-step photographs
- Safety considerations
- Material cost
- Retail price
- Required project passes
- Premium project designation
- Required workstation type
- Current availability
- Seasonal availability
- Publication status
- Project guide version
- QR code
- Online project URL

Example project categories:

- Watercolor
- Painting
- Mixed media
- Collage
- Woodcraft
- Clay
- Sculpture
- Printmaking
- Textile art
- Seasonal crafts

Projects should be able to be published, unpublished, archived and temporarily unavailable.

## 7. Immersive customer project lookbook

The customer-facing project catalog should resemble a thoughtfully designed art lookbook rather than a traditional online product grid.

Create an immersive browsing mode with approximately one project per page.

Each page should emphasize:

- Large, beautiful project photography
- Project title
- Creative possibilities
- Estimated duration
- Suggested age range
- Difficulty
- Price or required project passes
- Available supplies
- Additional inspirational examples
- Simple project selection

Support:

- Swipe navigation
- Previous and next navigation
- Category filtering
- Project number lookup
- Selecting multiple projects
- Adding multiple quantities of the same project
- Returning to a project overview
- Direct project links
- QR code navigation

Customers should be able to browse anonymously before signing in.

Physical printed lookbooks will also be available throughout the studio so that browsing does not monopolize the customer-facing tablet.

Each physical lookbook project should include its permanent project identifier and a QR code linking to the corresponding digital project page.

## 8. Project passes and discounted packs

Customers should be able to purchase individual projects or discounted multi-project packs.

Project packs must not require customers to choose specific projects at the time of purchase.

Illustrative pricing:

- One project: $30
- Three projects: $81
- Six projects: $144

These are configurable example prices, not finalized business rules.

Support arbitrary pack sizes, discounts and promotional offers.

A customer may:

- Use all purchased passes during one visit.
- Use passes across multiple visits.
- Share passes with household members.
- Use passes for guests.
- Purchase additional passes at any time.
- Combine existing passes with additional purchases.

Do not require physical membership cards or coupon codes.

Maintain a project pass ledger rather than relying solely on an editable balance.

Ledger events should include:

- Purchases
- Reservations or temporary holds
- Hold releases
- Redemptions
- Refunds
- Administrative adjustments
- Promotional credits
- Membership allocations
- Expiration, if applicable

Maintain an audit trail and prevent duplicate redemption, negative balances and race conditions.

Keep expiration, transferability, sharing, premium project pricing and cancellation policies configurable. Do not hard-code these as finalized policies.

Treat prepaid project entitlements separately from cash balances and Square payment records.

## 9. Memberships and subscriptions

Support future recurring paid studio memberships.

Potential membership benefits include:

- Monthly project credits
- Discounted additional projects
- Priority reservations
- Exclusive projects
- Special events
- Other configurable benefits

Support membership status, recurring payments, renewals, cancellations and credit allocation.

Keep paid memberships separate from free marketing and newsletter subscriptions.

Membership pricing, rollover rules, cancellation policies and benefits have not been finalized.

Implement the necessary foundations without prematurely committing to a particular membership model.

## 10. Creation Station check-in

The desired returning-customer experience should be extremely simple.

Target workflow:

1. Customer arrives.
2. Staff looks up their account by name, or customer signs in through the kiosk.
3. Display available project passes.
4. Confirm participants and seating requirements.
5. Select projects and quantities.
6. Verify project kit availability and studio capacity.
7. Apply existing project passes.
8. Collect additional payment only when necessary.
9. Confirm the visit.
10. Notify staff to prepare or deliver project kits.
11. Customer begins creating.

The target is to complete a straightforward returning-customer check-in in under 30 seconds when practical.

Customers should not need to explain their purchase history or produce receipts.

If a customer does not have sufficient passes, offer:

- Purchasing an individual project.
- Purchasing another discounted pack.
- Paying a premium-project difference where applicable.

Staff should be able to complete the entire process on behalf of the customer.

## 11. Reservations and studio capacity

Build a unified reservation and resource management system for both instructor-led classes and Creation Station.

The system must account for:

- Physical rooms
- Classrooms
- Tables
- Workstations
- Seat capacity
- Project kit availability
- Participant count
- Accompanying caregivers
- Estimated project duration
- Class schedules
- Staff-defined closures
- Preparation and cleanup buffers

Support three Creation Station reservation types:

### Specific project reservation

Customers select projects in advance. Reserve the necessary kits and workspace.

### General studio reservation

Customers reserve seats or a workspace but choose their projects upon arrival.

Clearly communicate that specific projects are subject to availability.

### Walk-in visit

Staff or customers check real-time availability and immediately initiate a visit when capacity permits.

Support waitlists and alternative reservation times when capacity is unavailable.

Allow rooms and tables to be reassigned between instructor-led classes and Creation Station when appropriate.

For example, an unused classroom may become overflow Creation Station space.

Reservations should temporarily hold project passes and inventory as applicable. Permanent redemption should normally occur at check-in.

Cancellations and expired reservations must release held resources according to configurable policies.

Prevent double-booking and inventory overselling through server-side transactional controls.

## 12. Project kits and inventory

Every Creation Station project should have a standardized prepared kit.

A kit may include:

- Pre-portioned consumable materials
- Reusable tools
- Brushes
- Scissors
- Paint palettes
- Project-specific supplies
- Reusable project container or tray
- Laminated spiral-bound project instruction guide

Distinguish between consumable materials and reusable studio assets.

Initially prioritize prepared-kit inventory tracking. Design the system to support component-level inventory and bills of materials later.

Support:

- Prepared kit quantities
- Reserved kit quantities
- Available kit quantities
- Kits currently in use
- Kits awaiting cleaning
- Kits awaiting replenishment
- Damaged or missing components
- Reorder thresholds
- Estimated material costs
- Inventory adjustments
- Replenishment history

Inventory should be shared appropriately between class activities and Creation Station.

### Kit lifecycle

1. Prepare project kit.
2. Mark kit available.
3. Reserve or assign kit to customer.
4. Deliver kit to workstation.
5. Customer completes project.
6. Customer takes finished artwork home.
7. Staff retrieves reusable components and guide.
8. Staff cleans and replenishes the kit.
9. Mark kit available again.

The project guide's materials checklist should also assist employees during replenishment.

## 13. Studio fulfillment and operational dashboard

Create a real-time staff activity and fulfillment queue.

Display:

- Upcoming classes
- Class attendance
- Students currently under studio supervision
- Pending student pickups
- Upcoming reservations
- Arriving customers
- Creation Station visits
- Current seating availability
- Requested project kits
- Kits awaiting preparation
- Kits ready for delivery
- Active projects
- Kits awaiting replenishment
- Low inventory alerts

Example visit statuses:

- Reserved
- Arrived
- Checked in
- Preparing kits
- Ready
- In progress
- Completed
- Cancelled
- No-show

Staff should receive relevant notifications when customers complete kiosk workflows.

For example, when a family selects three projects and checks in through the kiosk, staff should immediately see the participants, selected projects, payment status and seating requirements.

Avoid requiring customers to repeat information already entered into the kiosk.

## 14. Square integration and commerce

Square will handle payment processing.

Evaluate the existing integration capabilities and appropriate Square APIs and hardware before selecting the final implementation.

Artisan Hollow should manage:

- Customer accounts
- Orders
- Project entitlements
- Project passes
- Classes and enrollment
- Membership benefits
- Reservations
- Inventory
- Studio operations
- Business reporting

Square should handle applicable:

- In-person payments
- Online payments
- Payment receipts
- Refund processing
- Recurring payments where appropriate
- Payment transaction records

Support staff-assisted sales and potentially customer-initiated payments through the kiosk and online portal.

Use Square-supported payment hardware or secure payment interfaces.

Do not store raw payment card information.

Implement appropriate:

- Payment status synchronization
- Webhook verification
- Idempotency
- Duplicate payment prevention
- Refund reconciliation
- Failed payment handling
- Order-to-payment association
- Administrative transaction history

A customer purchase, payment, project entitlement, reservation and studio visit should be separate but related domain objects.

Do not assume a successful reservation means a successful payment.

Do not issue paid passes until payment is verified.

Use Square sandbox and test credentials during development. Do not make live charges or enable live payment flows without explicit approval.

Review applicable sales tax and prepaid entitlement accounting requirements before production launch.

## 15. Publishing and print materials

Create a dedicated Publishing module within the Artisan Hollow administration application.

This is an important part of the overall studio identity.

The physical studio should have four complementary publishing formats:

1. Digital project catalog
2. Physical printed project lookbooks
3. Reusable laminated project instruction guides
4. Periodic printed studio zine

The system should use a single master project record as the authoritative source for these materials.

Avoid requiring staff to independently recreate project descriptions, images, instructions and other information for every publishing format.

### A. Physical project lookbooks

Create print-friendly project lookbook templates.

Requirements:

- Approximately one project per page
- Large project photography
- Project title
- Description
- Suggested age range
- Estimated duration
- Difficulty
- Project identifier
- QR code
- Inspirational examples where appropriate

Support selecting which projects appear in a lookbook, arranging their order and exporting a print-ready PDF.

Physical books do not need to contain real-time inventory quantities.

Customers can identify projects by number or scan a QR code to check digital availability.

### B. Reusable project instruction guides

Each project kit should include a reusable spiral-bound, laminated instruction book.

Suggested physical format:

- Approximately 5.5 × 8.5 inches
- Plastic spiral coil binding
- Approximately 8–12 pages, depending on the project
- Wipe-clean laminated or water-resistant pages
- Large photographs
- Clear, concise instructions
- Attractive editorial design

The guide should include:

- Project cover
- Project identifier
- Guide version
- Materials checklist
- Included tools
- Preparation instructions
- Step-by-step instructions
- Photographs for relevant steps
- Tips and techniques
- Safety considerations
- Inspirational examples
- Variations encouraging individual creativity
- Cleanup or completion guidance

The goal is to teach techniques and encourage creativity, not force customers to reproduce one predetermined finished product.

Support generating printable guides from the master project record.

Support version control so staff can identify outdated printed guides.

### C. The Hollow — Studio zine

The official zine title is **The Hollow**.

Do not call it The Hollow Press.

The Hollow is a small independent printed art and community publication distributed by Artisan Hollow.

It should feel like a collectible creative publication rather than a conventional advertising flyer.

Potential content:

- Illustrated cover
- Issue number
- Publication date
- Studio announcements
- Upcoming classes
- Featured Creation Station projects
- Seasonal activities
- Art tutorials
- Creative exercises
- Community artwork
- Membership promotions
- Upcoming events
- General Artisan Hollow advertising
- Studio location and hours
- Booking and registration QR codes

Customer artwork must only be published with appropriate permission.

Support:

- Creating and managing zine editions
- Draft and published status
- Issue numbers
- Seasonal editions
- Selecting featured projects
- Selecting featured classes
- Editorial content blocks
- Cover artwork
- Reusable page templates
- Print-ready PDF generation
- Publication archives
- QR code generation

An initial eight-page publication is a reasonable working format, but page count should remain flexible.

Initially plan for quarterly publication, with the ability to publish more frequently later.

### D. Newspaper stands and distribution

The Hollow will be distributed using vintage newspaper-style stands with hinged pull-down doors.

The stands may be restored and branded with Artisan Hollow's visual identity.

Potential locations:

- Studio entrance
- Coffee shops
- Bookstores
- Family-oriented businesses
- Community centers
- Other approved partner locations

Support managing:

- Distribution locations
- Newspaper stand identifiers
- Assigned zine editions
- Initial distribution quantities
- Replenishment quantities
- Distribution dates
- Remaining stock estimates
- Location-specific QR codes
- Marketing attribution
- Printing and distribution expenses

Track QR code referrals where practical to determine which publications and distribution locations generate:

- Website visits
- Customer registrations
- Class enrollments
- Reservations
- Purchases

Do not automatically assume a QR scan represents a unique person or a completed sale.

Respect privacy and communication consent requirements.

## 16. Customer-facing visual design

The application should reflect the identity of an independent, welcoming neighborhood art studio.

Initial design direction:

- Warm cream backgrounds
- Muted greens
- Natural wood tones
- Terracotta accents
- Editorial typography
- Beautiful art photography
- Thoughtful spacing
- Simple navigation
- Large touch-friendly controls
- Minimal visual clutter

This aesthetic is provisional and should be implemented through reusable design tokens rather than hard-coded across individual components.

Ensure strong text contrast.

Never use white text on light backgrounds. Use dark green or charcoal text on light surfaces. Reserve white text for sufficiently dark surfaces.

Explicitly test light mode, dark mode and inherited browser styles.

Target WCAG AA accessibility where practical.

### Customer kiosk home screen

Prominently distinguish:

- Art Classes
- Creation Station

Other customer functions should include:

- Class check-in
- Student pickup
- Explore projects
- Explore classes
- My account
- Passes and memberships
- Reservations
- Registration
- Newsletter subscription

The kiosk should be more visually immersive than the staff application.

The staff interface should prioritize speed, information density where appropriate and operational efficiency.

## 17. Shared-device security and privacy

The customer kiosk is a public shared device.

Implement:

- Automatic session timeout
- Explicit finish/sign-out action
- Session and cart clearing between customers
- Restricted exposure of sensitive information
- Appropriate customer verification
- Protection against accessing another household's information
- Separate staff authentication
- Staff-only operational screens
- Secure handling of payments
- Protection against browser history exposing customer information

Do not display full customer directories or lists of children on the public kiosk.

Ensure that sensitive guardian, custody, medical and pickup information is restricted to appropriately authorized staff.

Evaluate existing Supabase authentication, row-level security policies, storage policies and server-side authorization.

Do not rely on frontend route hiding as a security boundary.

## 18. Optional personal artwork portfolio

Design for an optional customer feature called My Creations.

Customers could maintain a personal history of completed projects, including:

- Project name
- Completion date
- Participant
- Optional photograph of completed artwork
- Optional notes

This may encourage repeat visits and give families a creative record over time.

Keep artwork private by default.

Publishing customer artwork or using it in marketing requires separate appropriate consent.

Treat this as a later enhancement rather than a launch dependency.

## 19. Business reporting

Provide foundations for business reporting across:

- Class enrollment
- Class attendance
- Class capacity utilization
- Creation Station visits
- Studio capacity utilization
- Project popularity
- Project pass sales
- Outstanding project entitlements
- Pass redemption
- Membership activity
- Customer retention
- Repeat visits
- Material costs
- Inventory utilization
- Project contribution margins
- Revenue by business module
- Average transaction size
- Marketing attribution
- Zine printing and distribution expenses

Clearly distinguish cash collected from services delivered and prepaid projects that have not yet been redeemed.

## 20. Budget and cost assumptions

These are preliminary planning estimates for the physical business, not finalized prices or software implementation requirements.

Publishing and print:

- Restored newspaper stand: $150–300
- First 500 zines: $250–550
- Printer, laminator, coil binder and starter supplies: $390–720
- Materials for 60 reusable project guides: $180–360
- Three printed project lookbooks: $75–150

Creation Station and classes:

- Initial consumable inventory for 100 projects across approximately 20 designs: $500–1,200
- Reusable containers and tools: $250–600
- Incremental furniture and storage: $500–1,500
- Initial class materials: $150–400

Technology:

- Customer-facing tablet and stand: $250–450
- Additional Square hardware: $0–300
- Signage and QR displays: $75–200

Optional expansion:

- Additional newspaper stand: $150–300
- Additional tablet: $250–450

Recurring planning estimates:

- Zine printing: $250–550 per quarterly issue
- Software hosting and services: $20–100 per month
- Standard project consumables: $5–12 per project
- Square payment fees: dependent on current pricing and integration

These estimates exclude rent, deposits, utilities, insurance, payroll, renovations, development labor, shipping and taxes.

Keep business pricing and cost assumptions configurable.

## 21. Architectural principles

Adhere to the following principles:

- One customer account across all studio experiences.
- Instructor-led classes and Creation Station remain distinct business modules.
- One master project catalog.
- One unified resource and capacity management system.
- Shared customer records, not duplicate databases.
- Separate purchases, payments, passes, reservations and visits.
- Transactional inventory and entitlement management.
- Staff-assisted and self-service workflows.
- No mandatory native app download.
- Square handles money.
- Artisan Hollow handles studio operations.
- Digital and physical publishing share master content.
- Customer safety and privacy are foundational.
- Technology should remain unobtrusive during the physical art experience.
- Prefer simple, maintainable solutions over unnecessary architectural complexity.

## 22. Implementation strategy

Do not attempt to implement the entire vision as one uncontrolled change.

First, inspect the existing application and establish its current state.

Produce a gap analysis covering:

- Existing functionality
- Functionality requiring modification
- Missing functionality
- Existing database schema
- Required schema changes
- Authentication
- Authorization
- Security
- Existing tests
- Deployment configuration
- Dependencies
- Architectural risks
- Migration considerations

Create a persistent product specification and implementation roadmap within the repository.

Suggested documentation:

- docs/ARTISAN_HOLLOW_VISION.md
- docs/PRODUCT_REQUIREMENTS.md
- docs/ARCHITECTURE.md
- docs/DATA_MODEL.md
- docs/IMPLEMENTATION_ROADMAP.md
- docs/SECURITY.md
- docs/PUBLISHING.md
- docs/SQUARE_INTEGRATION.md

Adapt paths to existing repository conventions.

### Suggested implementation phases

Phase 0 — Existing application assessment

- Inspect current implementation.
- Validate existing functionality.
- Identify security and architectural issues.
- Document current state.
- Establish baseline tests.

Phase 1 — Shared foundations

- Unified customer and household model.
- Guardian and participant relationships.
- Role-based access.
- Shared application navigation.
- Preserve existing class workflows.

Phase 2 — Project catalog and inventory

- Master project records.
- Project photography.
- Materials and instructions.
- Prepared kit inventory.
- Staff catalog management.

Phase 3 — Creation Station commerce

- Project packs.
- Project pass ledger.
- Staff-assisted purchases.
- Pass redemption.
- Creation Station walk-in check-in.

Phase 4 — Studio operations

- Fulfillment queue.
- Rooms, tables and workstations.
- Shared capacity.
- Reservations.
- Waitlists.
- Kit replenishment.

Phase 5 — Customer kiosk and online portal

- Customer-facing home screen.
- Registration and authentication.
- Immersive project lookbook.
- Class check-in.
- Creation Station check-in.
- Customer account management.
- Reservation workflows.

Phase 6 — Square integration

- Sandbox integration.
- In-person and online payment flows.
- Payment reconciliation.
- Refunds.
- Webhook and transaction integrity.

Phase 7 — Publishing

- Print-ready project lookbooks.
- Reusable project instruction guides.
- The Hollow zine edition management.
- PDF generation.
- Distribution location management.
- QR code attribution.

Phase 8 — Growth features

- Memberships.
- Recurring billing.
- Personal artwork portfolios.
- Advanced inventory.
- Expanded reporting.
- Marketing analytics.

Adjust phase sequencing based on dependencies and the existing application. Student safety, authentication and transaction integrity must not be postponed if affected by an earlier phase.

## 23. Testing and acceptance criteria

Include automated tests where appropriate for:

- Existing class check-in regression
- Guardian permissions
- Authorized and unauthorized pickup
- Physical handoff confirmation
- Household account access
- Customer kiosk session isolation
- Project pass purchases
- Multiple project quantities
- Shared pass redemption
- Insufficient pass balances
- Concurrent redemption attempts
- Reservations and cancellations
- Capacity conflicts
- Inventory conflicts
- Payment failure
- Duplicate payment webhooks
- Refund reconciliation
- Role-based permissions
- Supabase row-level security
- Project publishing
- QR code routing
- PDF generation
- Mobile and tablet layouts
- Text contrast
- Light and dark mode

Use clearly identified fictional data for development and demonstrations.

Do not use real children's personal information in test fixtures.

## 24. Execution instructions

Begin by reviewing the repository and confirming the correct project.

Then:

1. Document the complete vision and requirements above.
2. Produce a current-state assessment.
3. Identify implementation dependencies and risks.
4. Establish an incremental implementation plan.
5. Begin implementing the shared foundations and the highest-priority changes that can safely be completed.
6. Preserve existing functionality.
7. Run available tests, linting, type checking and builds.
8. Document completed work and outstanding work.
9. Commit changes to an appropriate feature branch.
10. Prepare a pull request when the changes are ready for review.

Do not overwrite unrelated Differance Labs projects.

Do not perform destructive database migrations, modify production customer data, enable live Square payments or expose private customer information without explicit approval.

Use backward-compatible migrations where possible.

Do not hard-code secrets or production credentials.

If an architectural or business decision has not been finalized, document the assumption and make the behavior configurable where practical.

Prioritize a functional, coherent studio management platform over prematurely implementing every possible feature.

The end goal is an integrated platform that allows Artisan Hollow to operate instructor-led art classes, self-guided creative experiences, customer accounts, reservations, commerce, inventory, student safety and physical publishing from one system.
