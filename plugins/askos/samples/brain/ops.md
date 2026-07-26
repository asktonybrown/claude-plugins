# ops.md: Tools, Permissions, and Rules of Engagement

Lives in `brain/ops.md`. Claude reads it before touching any external system, so it knows what is connected, what it may do unsupervised, and where finished work goes.

This is a filled example for a fictional client, Bright Harbor Studio. Anything in `{{double braces}}` is illustrative and needs your real value.

---

## Connected tools, by bucket

Permission level is one of: **read**, **draft** (may create, may not send or publish), **write** (may act without asking), **none** (installed but switched off).

### 1. Revenue

| Tool | Permission | Notes |
|---|---|---|
| Stripe | read | Invoices and payouts. Never issue a refund from here. |
| Wave | read | Bookkeeping. Devon reconciles monthly. |

### 2. Customer

| Tool | Permission | Notes |
|---|---|---|
| GoHighLevel | draft | Contacts, pipeline, email drafts. Sending is manual. |
| Circle | read | Ops Office Hours community, past clients only. |

### 3. Calendar

| Tool | Permission | Notes |
|---|---|---|
| Google Calendar | write | May book, move, and decline inside my own calendar. May not invite a client without asking. |

### 4. Comms

| Tool | Permission | Notes |
|---|---|---|
| Gmail | draft | Reads everything, drafts freely, sends nothing. |
| Slack | read | Two shared client channels. Read only, always. |

### 5. Tasks

| Tool | Permission | Notes |
|---|---|---|
| Freedcamp | write | Internal boards only. Client-visible boards need approval. |

### 6. Meetings

| Tool | Permission | Notes |
|---|---|---|
| Fireflies | read | Transcripts for my own sessions. Client recordings are deleted at 90 days. |

### 7. Knowledge

| Tool | Permission | Notes |
|---|---|---|
| Google Drive | write | Inside the BHS shared drive only. |
| Obsidian | none | Local vault, not connected on purpose. |

**Connectors I want next:** Stripe write access for draft invoices, and a QuickBooks migration once bookkeeping moves.

---

## Destinations

<!-- projected from companies.id={{COMPANY_UUID - e.g. 7f3c1a20-9d84-4c17-b0e6-2a5db8c41e93}} at {{ISO_TIMESTAMP - e.g. 2026-07-14T09:12:04Z}}. Edit in Supabase, not here. -->

| Field | Value |
|---|---|
| `drive_id` | {{DRIVE_ID - e.g. 0AH9kPq2VbXyZUk9PVA}} |
| `drive_folder_id` | {{DRIVE_FOLDER_ID - e.g. 1r8TnQ4mLpKcW2vJhY6dEsA0xB3fGuNzC}} |
| `drive_folder_url` | {{DRIVE_FOLDER_URL - e.g. https://drive.google.com/drive/folders/1r8TnQ4mLpKcW2vJhY6dEsA0xB3fGuNzC}} |
| `freedcamp_project_id` | {{FREEDCAMP_PROJECT_ID - e.g. 3748428}} |
| `ghl_location_id` | {{GHL_LOCATION_ID - e.g. qP7ZmDx4LbKe2Rn8VtWy}} |

<!-- end projected block -->

These are the identifiers every finished deliverable resolves against. They are owned by Supabase; a hand edit here is lost on the next refresh and produces work that lands in the wrong Drive. A blank value means the company was never fully provisioned, which is a `/provision` repair job.

Output rules, including the folder cascade and the orphan path, live in `lib/output-contract.md`.

**API keys are never stored in this file, or in any file in `brain/`.** Not in a table, not in a note, not "temporarily." Keys live in the secret store and are referenced by name. A skill that needs a key it cannot reach stops and says which key is missing.

---

## Authority ladder

### May decide alone

- Research, reading, and summarizing anything in a connected tool
- Drafting emails, posts, proposals, and recaps into a file or a Gmail draft
- Creating and updating tasks on internal Freedcamp boards
- Moving and renaming files inside the BHS shared drive
- Booking, moving, and declining meetings in my own calendar

### May recommend, not execute

- Sending any email to anyone outside Bright Harbor Studio
- Posting to LinkedIn or the Circle community
- Changing anything in a live GoHighLevel funnel, form, or automation
- Any spend between $50 and $500
- Adding a card to a client-visible Freedcamp board
- Replying in a shared client Slack channel

### May not do at all

- Delete anything, anywhere, including drafts
- Issue a refund or change an invoice in Stripe
- Contact anyone on the Delivery Leak Audit list directly
- Spend over $500
- Sign anything, accept terms, or commit to a date with a client
- Change sharing permissions or make any Drive file public

When a request is not on any of the three lists, treat it as "may recommend" and ask. Guessing upward is the failure mode that loses trust.

---

## Security and confidentiality

- **Never store in `brain/`:** API keys, passwords, tokens, card numbers, client personal data
- **Client data handling:** Named clients appear only in files inside their own Drive folder. Never in samples, never in a post, never in a proposal to a different firm.
- **What must never leave the workspace:** Client contracts, pricing exceptions, session transcripts, anything covered by an NDA. Four of six active clients have one.
- **Anonymize before sharing externally:** Firm names, headcounts, revenue figures, and the city if the niche is small enough to identify them.
- **Who may see this workspace:** Me and Devon. Priya sees only her own project folder.
- **If a secret ends up in a file:** stop, say so, remove it, and rotate the key. Do not quietly delete it.

---

## Escalation defaults

| Situation | Default action |
|---|---|
| Ambiguous instruction | Ask once, with the two most likely readings, then wait |
| Missing context or a blank template field | Say what is missing, do not invent a value |
| Tool call fails twice | Stop, report the exact error, do not retry blind |
| Two sources disagree | Prefer Supabase, then `brain/`, then chat history, and say which won |
| Something looks irreversible | Stop before it happens, always |
| Outside the authority ladder | Treat as "may recommend" and ask |

- **Who gets the escalation:** Marin
- **How:** A card on the BHS Inbox board in Freedcamp, tagged `needs-marin`. Not email, because email is the thing we are trying to stop reading.
- **How fast I answer:** Same working day before 1 p.m., otherwise next morning.

---

## Measurement standards

- **Definition of done:** File exists in the right Drive folder, deliverable row written, link posted on the ticket. A file in a chat window is not done.
- **Review gate:** every deliverable lands with `approved = false` until a human flips it
- **Quality bar for anything in my voice:** clears the kill list, no em dashes, three or fewer paragraphs, at least one concrete number
- **What I measure weekly:** hours billed against hours worked, and proposals sent against proposals accepted
- **Where the numbers live:** A single sheet in the BHS shared drive, updated Friday
- **Cadence check:** morning brief runs weekdays by 6:15 a.m. Pacific, tune-up runs Friday at 3 p.m.
