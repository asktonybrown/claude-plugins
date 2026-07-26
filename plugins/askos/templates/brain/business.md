# business.md: What You Sell and Who You Sell It To

Lives in `brain/business.md`. Every skill that writes copy, plans work, or scores the system reads it, so it has to be true rather than aspirational.

Replace every `~~placeholder` with your answer.

---

## Company

<!-- projected from companies.id=<uuid> at <ISO timestamp>. Edit in Supabase, not here. -->

| Field | Value |
|---|---|
| Name | ~~projected_from_companies.name |
| Entity code | ~~projected_from_companies.entity |
| Industry | ~~projected_from_companies.industry |
| Website | ~~projected_from_companies.website_url |
| Provisioned | ~~projected_from_companies.provisioned_at |

<!-- end projected block -->

Everything above this line comes from Supabase and is overwritten on the next refresh. Hand edits are lost silently. Change it in `companies`, then run `/scaffold` to reproject. Everything below is yours to write.

---

## Brands

<!-- projected from brands where company_id=<uuid> at <ISO timestamp>. Edit in Supabase, not here. -->

| Brand | Code | What it is | Site |
|---|---|---|---|
| ~~brand_name | ~~code | ~~one_line | ~~url |
| ~~brand_name | ~~code | ~~one_line | ~~url |

<!-- end projected block -->

---

## Offers by product class

One row per live offer. Product class comes from the askOS taxonomy in `templates/products.template.md`; use those exact words so tickets route correctly. Delete the classes you do not sell.

| Product class | Offer name | What it does | Price | Status |
|---|---|---|---|---|
| coaching | ~~offer_name | ~~one_line | ~~price | ~~live_or_paused |
| consulting | ~~offer_name | ~~one_line | ~~price | ~~live_or_paused |
| course | ~~offer_name | ~~one_line | ~~price | ~~live_or_paused |
| service | ~~offer_name | ~~one_line | ~~price | ~~live_or_paused |
| event | ~~offer_name | ~~one_line | ~~price | ~~live_or_paused |
| saas | ~~offer_name | ~~one_line | ~~price | ~~live_or_paused |
| community | ~~offer_name | ~~one_line | ~~price | ~~live_or_paused |
| content | ~~offer_name | ~~one_line | ~~price | ~~live_or_paused |
| merch | ~~offer_name | ~~one_line | ~~price | ~~live_or_paused |

- **Free or lead-magnet offer:** ~~name, ~~what_it_does
- **The one offer that pays the bills right now:** ~~offer_name

---

## Ideal customer

- **In one sentence:** ~~e.g. solo coaches who just crossed six figures and want to stop trading hours for dollars
- **Job title or role:** ~~role
- **Their stage:** ~~e.g. $5K to $30K per month, 0 to 2 team members
- **Where they are online:** ~~e.g. LinkedIn, Skool, YouTube comments
- **Who is not a fit:** ~~who_you_turn_away

The long version of this lives in `brain/audience.md`. Keep this section to four lines.

---

## Top pains, in their words

Quote them. Paraphrase loses the words that make copy convert.

1. "~~their_exact_quote_1"
2. "~~their_exact_quote_2"
3. "~~their_exact_quote_3"

---

## Top objections

1. **"~~objection_1"** My answer: ~~how_you_handle_it
2. **"~~objection_2"** My answer: ~~how_you_handle_it
3. **"~~objection_3"** My answer: ~~how_you_handle_it

---

## Revenue model

- **Where revenue actually comes from today:** ~~source, ~~rough_percent
- **Second source:** ~~source, ~~rough_percent
- **What I would rather not rely on:** ~~e.g. one-to-one hours
- **Where I want it to come from in 12 months:** ~~target_mix
- **Rough monthly recurring:** ~~number_or_none

---

## Priorities for the next 90 days

- **Revenue goal:** ~~number
- **Audience goal:** ~~number_and_channel
- **Build goal:** ~~the_one_thing_that_must_ship
- **One lever that would change everything:** ~~single_most_important_lever

---

## Time sinks

The work that eats the week and should not. This list is what `/level-up` and `/wf-map` read first.

1. ~~task, roughly ~~hours_per_week
2. ~~task, roughly ~~hours_per_week
3. ~~task, roughly ~~hours_per_week

---

## What is off-limits

- **Never promise:** ~~e.g. guaranteed results, done-for-you when it is done-with-you
- **Never compare us to:** ~~named_competitors_if_any
- **Claims we cannot make:** ~~e.g. medical, legal, financial advice
- **Topics we stay out of:** ~~topics
