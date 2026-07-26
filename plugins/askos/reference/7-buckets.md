# The 7 tool buckets

**This file is canonical. It is the single copy of the bucket map. `connect`, `browse-connectors`, and the C2 section of `reference/4-cs-framework.md` all link here.**

Every business runs on tools, and every tool falls into one of seven categories. Stage 3 maps what the client actually uses in each bucket, turns on the two must-haves, and records which buckets are empty so they can be filled over time.

**The two must-haves are Google Calendar in Bucket 3 and Gmail in Bucket 4.** Turn both on during Stage 3. Everything else gets recommended based on `brain/business.md` and the gaps recorded in `brain/ops.md`.

A bucket counts as reachable only when the connection is on **and** Claude has successfully pulled live data from it. Installed but signed out is zero.

---

## Bucket 1: Revenue

**What it does:** tracks money coming in. Invoicing, payment processing, financial dashboards, sales reporting.

**Common tools:** Stripe, GoHighLevel payments, QuickBooks, FreshBooks, Wave, PayPal Business, HoneyBook, Dubsado, Xero.

**What it unlocks:** the morning brief can surface overdue invoices and recent payments. `voice-writer` can draft a follow up on an unpaid invoice in the client's own voice.

**Question to ask:**

> "Bucket 1, Revenue: where money comes in, and where you check how the business is doing. Stripe, GoHighLevel payments, QuickBooks, that kind of thing. What do you use?"

---

## Bucket 2: Customer

**What it does:** stores and manages relationships. Contact database, lead tracking, deal pipeline.

**Common tools:** GoHighLevel, HubSpot, Salesforce, Notion, Airtable, Pipedrive, Close, ActiveCampaign.

**What it unlocks:** the morning brief can surface leads that have gone quiet for too long. `voice-writer` and `level-up` can personalize outreach with real contact history instead of guesses.

**Question to ask:**

> "Bucket 2, Customer: where you track clients and leads. GoHighLevel, HubSpot, a spreadsheet, whatever it is. What do you use?"

---

## Bucket 3: Calendar

**What it does:** manages time. Scheduled calls, reminders, recurring events, availability.

**Common tools:** Google Calendar, Outlook Calendar, Apple Calendar, Calendly (read only).

**What it unlocks:** the morning brief opens with today's schedule and prep notes for each meeting. Recurring reviews and the weekly tune-up have somewhere to live.

**Must-have.** Google Calendar is one of the two connections to turn on in Stage 3. Walk the client through it rather than leaving it as a recommendation.

**Question to ask:**

> "Bucket 3, Calendar: where your schedule lives. Google Calendar, Outlook, whatever you use to manage your time. What do you use?"

---

## Bucket 4: Comms

**What it does:** **both email and team messaging.** This is one bucket, not two. Client conversations and internal team chat both live here, because both are places a message arrives that the morning brief needs to see.

**Common tools:** email is Gmail or Outlook. Team messaging is Slack, Discord, Microsoft Teams, Telegram, or WhatsApp Business. Most clients have one of each, and the bucket is satisfied progressively: email first, team messaging when they have a team.

**What it unlocks:** the morning brief surfaces urgent email in one section and team messages in another. `voice-writer` drafts replies in the client's voice and saves them as drafts, never sends. `brief-source-comms` pulls from whichever messaging platforms are live and returns one combined section with each item tagged by platform.

**Must-have.** Gmail is the other of the two connections to turn on in Stage 3, alongside Google Calendar in Bucket 3. Turn it on with safe permissions: reads act without asking, sends and deletes are blocked or ask. Team messaging is not required to count this bucket as reachable; email alone satisfies it. Add messaging later without re-opening the bucket.

**Question to ask:**

> "Bucket 4, Comms: where you talk to clients and to your team. That covers both email and chat, so Gmail plus Slack, or Outlook plus Teams. What do you use for each?"

---

## Bucket 5: Tasks

**What it does:** tracks work in progress. To-do lists, project boards, assignments, deadlines.

**Common tools:** Freedcamp, ClickUp, Notion, Asana, Trello, Monday, Linear, Todoist, Things.

**What it unlocks:** the morning brief gains a Tasks section pulling what is overdue and what is due today. `tune-up` can spot work that has been blocked for weeks and propose the unblock.

**Question to ask:**

> "Bucket 5, Tasks: where you track what needs to get done. Freedcamp, ClickUp, Notion, Asana, Trello. What do you use?"

---

## Bucket 6: Meetings

**What it does:** records, transcribes, and summarizes calls. Video conferencing and meeting notes.

**Common tools:** Zoom, Google Meet, Fireflies, Otter, Fathom, Loom, Microsoft Teams meetings, Gong.

**What it unlocks:** `voice-writer` can pull yesterday's transcript and draft an accurate follow up instead of a generic one. The morning brief can carry forward action items from yesterday's calls.

**Question to ask:**

> "Bucket 6, Meetings: where you run and record your calls. Zoom, Google Meet, Fireflies for transcripts. What do you use?"

---

## Bucket 7: Knowledge

**What it does:** stores reference material, procedures, documentation, and shared team knowledge.

**Common tools:** Google Drive, Notion, Dropbox, Confluence, Coda, Obsidian (local only).

**What it unlocks:** `voice-writer` can cite the client's own procedures when drafting. Claude can answer questions about how a process actually works instead of describing how such a process usually works.

**Question to ask:**

> "Bucket 7, Knowledge: where you keep procedures, reference docs, and shared team knowledge. Google Drive, Notion, Confluence. What do you use?"

---

## Quick reference

| # | Bucket | What it covers | Must-have in Stage 3 |
|---|---|---|---|
| 1 | Revenue | Money in, invoicing, reporting | No, unlock later |
| 2 | Customer | Contacts, leads, pipeline | No, unlock later |
| 3 | Calendar | Schedule and events | **Yes: Google Calendar** |
| 4 | Comms | Email **and** team messaging | **Yes: Gmail** |
| 5 | Tasks | To-dos and project boards | No, unlock for the brief |
| 6 | Meetings | Calls and transcripts | No, unlock for `voice-writer` |
| 7 | Knowledge | Procedures, docs, reference | No, unlock for context |

Two connections to turn on today: **Google Calendar** in Bucket 3 and **Gmail** in Bucket 4. Everything else is recommended by `browse-connectors` based on the business, in the order that fills the most valuable empty bucket first.
