# ops.md: Tools, Permissions, and Rules of Engagement

Lives in `brain/ops.md`. Claude reads it before touching any external system, so it knows what is connected, what it may do unsupervised, and where finished work goes.

Replace every `~~placeholder` with your answer.

---

## Connected tools, by bucket

Seven buckets. Every business has something in each one, even if that something is a spreadsheet. Write the actual tool name, not the category. If a bucket is genuinely empty, write "none" so the audit can tell the difference between empty and unanswered.

Permission level is one of: **read**, **draft** (may create, may not send or publish), **write** (may act without asking), **none** (installed but switched off).

### 1. Revenue

Where money comes in and where you check how the business is doing.

| Tool | Permission | Notes |
|---|---|---|
| ~~tool | ~~read_draft_write_none | ~~note |

### 2. Customer

CRMs, communities, subscriber lists.

| Tool | Permission | Notes |
|---|---|---|
| ~~tool | ~~read_draft_write_none | ~~note |

### 3. Calendar

| Tool | Permission | Notes |
|---|---|---|
| ~~tool | ~~read_draft_write_none | ~~note |

### 4. Comms

Email, chat, anywhere you talk to people.

| Tool | Permission | Notes |
|---|---|---|
| ~~tool | ~~read_draft_write_none | ~~note |

### 5. Tasks

| Tool | Permission | Notes |
|---|---|---|
| ~~tool | ~~read_draft_write_none | ~~note |

### 6. Meetings

Recording, transcription, action items.

| Tool | Permission | Notes |
|---|---|---|
| ~~tool | ~~read_draft_write_none | ~~note |

### 7. Knowledge

Docs, wikis, transcripts, training material.

| Tool | Permission | Notes |
|---|---|---|
| ~~tool | ~~read_draft_write_none | ~~note |

**Connectors I want next:** ~~tool, ~~tool

---

## Destinations

<!-- projected from companies.id=<uuid> at <ISO timestamp>. Edit in Supabase, not here. -->

| Field | Value |
|---|---|
| `drive_id` | ~~projected_from_companies.drive_id |
| `drive_folder_id` | ~~projected_from_companies.drive_folder_id |
| `drive_folder_url` | ~~projected_from_companies.drive_folder_url |
| `freedcamp_project_id` | ~~projected_from_companies.freedcamp_project_id |
| `ghl_location_id` | ~~projected_from_companies.ghl_location_id |

<!-- end projected block -->

These are the identifiers every finished deliverable resolves against. They are owned by Supabase; a hand edit here is lost on the next refresh and produces work that lands in the wrong Drive. A blank value means the company was never fully provisioned, which is a `/provision` repair job, not something to fill in by hand.

Output rules, including the folder cascade and the orphan path, live in `lib/output-contract.md`.

**API keys are never stored in this file, or in any file in `brain/`.** Not in a table, not in a note, not "temporarily." Keys live in the secret store and are referenced by name. A skill that needs a key it cannot reach stops and says which key is missing.

---

## Authority ladder

What Claude and its agents may do without asking.

### May decide alone

- ~~e.g. research, summarizing, reading any connected tool
- ~~e.g. drafting anything into a file or a draft folder
- ~~e.g. creating and updating internal tasks
- ~~e.g. moving files inside my own Drive

### May recommend, not execute

- ~~e.g. sending any email to someone outside the company
- ~~e.g. publishing to social
- ~~e.g. changing a live funnel, form, or automation
- ~~e.g. spending money under ~~amount
- ~~e.g. replying to a client on my behalf

### May not do at all

- ~~e.g. delete anything, anywhere
- ~~e.g. contact a specific person or list
- ~~e.g. spend money over ~~amount
- ~~e.g. sign, agree to terms, or make a legal commitment
- ~~e.g. change permissions or share anything publicly

When a request is not on any of the three lists, treat it as "may recommend" and ask. Guessing upward is the failure mode that loses trust.

---

## Security and confidentiality

- **Never store in `brain/`:** API keys, passwords, tokens, card numbers, client personal data
- **Client data handling:** ~~e.g. named clients only in files inside their own folder, never in shared samples
- **What must never leave the workspace:** ~~e.g. pricing exceptions, contracts, anything under NDA
- **Anonymize before sharing externally:** ~~e.g. all client names and revenue figures
- **Who may see this workspace:** ~~names_or_just_me
- **If a secret ends up in a file:** stop, say so, remove it, and rotate the key. Do not quietly delete it.

---

## Escalation defaults

Applies when `brain/org.md` does not name an owner for the situation.

| Situation | Default action |
|---|---|
| Ambiguous instruction | Ask once, with the two most likely readings, then wait |
| Missing context or a blank template field | Say what is missing, do not invent a value |
| Tool call fails twice | Stop, report the exact error, do not retry blind |
| Two sources disagree | Prefer Supabase, then `brain/`, then chat history, and say which won |
| Something looks irreversible | Stop before it happens, always |
| Outside the authority ladder | Treat as "may recommend" and ask |

- **Who gets the escalation:** ~~name
- **How:** ~~e.g. a task on my Freedcamp board, not an email
- **How fast I answer:** ~~e.g. same working day

---

## Measurement standards

How a piece of work is judged finished.

- **Definition of done:** ~~e.g. file exists in the right Drive folder, deliverable row written, link posted on the ticket
- **Review gate:** every deliverable lands with `approved = false` until a human flips it
- **Quality bar for anything in my voice:** ~~e.g. passes the kill list, three or fewer paragraphs, one concrete number
- **What I measure weekly:** ~~metric, ~~metric
- **Where the numbers live:** ~~tool
- **Cadence check:** ~~e.g. morning brief runs every weekday by 7 a.m., tune-up every Friday
