# business.md: What You Sell and Who You Sell It To

Lives in `brain/business.md`. Every skill that writes copy, plans work, or scores the system reads it, so it has to be true rather than aspirational.

This is a filled example for a fictional client, Bright Harbor Studio. Anything in `{{double braces}}` is illustrative and needs your real value.

---

## Company

<!-- projected from companies.id={{COMPANY_UUID - e.g. 7f3c1a20-9d84-4c17-b0e6-2a5db8c41e93}} at {{ISO_TIMESTAMP - e.g. 2026-07-14T09:12:04Z}}. Edit in Supabase, not here. -->

| Field | Value |
|---|---|
| Name | Bright Harbor Studio LLC |
| Entity code | BHS |
| Industry | Operations consulting |
| Website | {{WEBSITE - e.g. brightharborstudio.com}} |
| Provisioned | {{ISO_TIMESTAMP - e.g. 2026-02-03T16:40:11Z}} |

<!-- end projected block -->

Everything above this line comes from Supabase and is overwritten on the next refresh. Hand edits are lost silently. Change it in `companies`, then run `/scaffold` to reproject. Everything below is yours to write.

---

## Brands

<!-- projected from brands where company_id={{COMPANY_UUID}} at {{ISO_TIMESTAMP}}. Edit in Supabase, not here. -->

| Brand | Code | What it is | Site |
|---|---|---|---|
| Bright Harbor Studio | BHS | The consultancy and its done-with-you engagements | {{WEBSITE}} |
| The Harbor Method | HRB | The licensed program and its templates | {{WEBSITE - e.g. harbormethod.co}} |

<!-- end projected block -->

---

## Offers by product class

One row per live offer. Product class comes from the askOS taxonomy in `templates/products.template.md`; use those exact words so tickets route correctly.

| Product class | Offer name | What it does | Price | Status |
|---|---|---|---|---|
| consulting | The Harbor Method | 6-week done-with-you build of a firm's delivery system | $6,500 | live |
| consulting | Harbor Retainer | Monthly upkeep and quarterly review after the build | $1,200/mo | live |
| coaching | Ops Office Hours | Fortnightly group call for past clients | $150/mo | live |
| course | The One-Page Process Kit | Self-paced templates plus four short videos | $290 | live |
| event | Systems Sprint Workshop | Half-day virtual workshop, run quarterly | $95 | live |
| service | Process Documentation Pass | Fixed-scope write-up of an existing workflow | $1,800 | paused |

- **Free or lead-magnet offer:** The Delivery Leak Audit, a 12-question scorecard that shows where a firm loses hours between signature and invoice
- **The one offer that pays the bills right now:** The Harbor Method

---

## Ideal customer

- **In one sentence:** Owners of 5 to 20 person professional services firms who are past the referral-luck stage and cannot take on more work without breaking delivery
- **Job title or role:** Founder, managing partner, or the one person quietly running operations on top of their real job
- **Their stage:** $600K to $3M a year, profitable, no ops hire
- **Where they are online:** Industry association Slack groups, LinkedIn, a handful of paid peer communities
- **Who is not a fit:** Solo freelancers with no team, and anyone shopping for a done-for-you agency

The long version of this lives in `brain/audience.md`. Keep this section to four lines.

---

## Top pains, in their words

1. "Every project runs fine until I stop watching it."
2. "I have three people asking me the same question every week and I have answered it three times."
3. "I do not actually know what a project costs us until it is over."

---

## Top objections

1. **"We already tried documenting this and nobody used it."** My answer: You wrote it as a manual. We build it as the actual path the work travels, inside the tool your team already opens.
2. **"Six weeks is a lot while we are this busy."** My answer: It is four hours a week from you, and three of them replace meetings you are already having.
3. **"Can you just do it for us?"** My answer: No. A system your team did not help build is a document, not a process. That is the failure you already paid for once.

---

## Revenue model

- **Where revenue actually comes from today:** Harbor Method builds, roughly 70%
- **Second source:** Retainers, roughly 20%. Course and workshops make up the rest.
- **What I would rather not rely on:** My own delivery hours, which cap out at three concurrent builds
- **Where I want it to come from in 12 months:** 45% builds, 30% retainers, 25% licensed program and course
- **Rough monthly recurring:** {{MRR - e.g. $9,400}}

---

## Priorities for the next 90 days

- **Revenue goal:** {{NUMBER - e.g. $145K booked}}
- **Audience goal:** 600 people on the Delivery Leak Audit list
- **Build goal:** Certify two independent consultants to deliver the Harbor Method without me
- **One lever that would change everything:** Getting the build out of my calendar so it can run twice at once

---

## Time sinks

The work that eats the week and should not. This list is what `/level-up` and `/wf-map` read first.

1. Rewriting the same proposal for every inbound lead, roughly 4 hours a week
2. Turning session recordings into client-facing recaps, roughly 3 hours a week
3. Chasing missing documents before a kickoff, roughly 2 hours a week

---

## What is off-limits

- **Never promise:** A revenue increase, a headcount reduction, or any result inside the six weeks. We promise a working system, not an outcome we do not control.
- **Never compare us to:** Any named competitor, ever. We describe the old way as a category.
- **Claims we cannot make:** Legal, tax, or employment advice. We route those to the client's own counsel.
- **Topics we stay out of:** Client staffing decisions and anything involving an individual employee's performance.
