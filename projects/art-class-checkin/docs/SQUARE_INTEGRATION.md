# Square integration plan

The selected check-in app records a staff member's manual payment confirmation for a dated class. It has no Square SDK, payment webhook, paired terminal, order ledger or verified payment feed. This increment adds customer identity only. Keep using the existing Paid workflow for class reconciliation.

## Sandbox evaluation

| Surface | Candidate and question to settle |
| --- | --- |
| Staff POS | Pair a Square Terminal to the studio POS using the Devices and Terminal APIs. Validate sandbox checkout initiation, cancellation and retrieval of the payment reference. Confirm compatible hardware, location and receipt handling with the studio before selecting the device. [Square Terminal API](https://developer.squareup.com/docs/terminal-api/overview) |
| Online Studio | Evaluate Square's Web Payments SDK to tokenize payment details and the server-side Payments API to process the token. Review the required HTTPS and CSP settings on the payment surface. Handle raw card details exclusively inside Square's secure interface. [Web Payments SDK](https://developer.squareup.com/docs/web-payments/overview) |
| Shared kiosk | Test a nearby paired terminal versus staff-assisted checkout against the actual counter layout. Tie completion to the correct order across customer changes. Clear the customer session after the visit. |

## Studio records and acceptance

1. Create a studio order with priced line items, account, currency and location. Persist one idempotency key per payment attempt and associate the Square payment ID with that order. Keep reservations, visits and pass balances in their own records.
2. Validate the webhook signature against its configured notification URL, unmodified request body and signing key. Record event IDs uniquely and allow safe redelivery. Fetch authoritative payment state when events arrive late or out of order. [Webhook verification](https://developer.squareup.com/docs/webhooks/step3validate) · [Event deduplication](https://developer.squareup.com/docs/webhooks/step1createurl)
3. Issue purchased passes once, in a transaction, after the server verifies the completed payment, expected amount/currency and studio order association. Treat pending, declined and cancelled attempts as unpaid. Keep the webhook inbox and entitlement reconciliation independent of a browser redirect or reservation status. [Square payment states](https://developer.squareup.com/docs/payments-api/take-payments)
4. Reconcile full and partial refunds to their original payment and entitlement events. A refund after redemption needs a defined staff review policy. Record adjustments with actor and reason. Exercise duplicate, failed, interrupted and out-of-order events in the sandbox before enabling any paid studio flow.

The studio still needs to choose hardware, policies and the launch environment, review sales tax and prepaid accounting, and authorize live payment activation. No prices, provider credentials or live endpoints are configured by the foundation migration.
