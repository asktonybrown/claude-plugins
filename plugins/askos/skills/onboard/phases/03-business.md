# Business

**What this phase does:** Builds the file every copy, planning, and scoring skill reads: what the company sells, who buys it, how the money actually arrives, what eats the week, and what must ship in the next ninety days.

**Time:** 15 minutes.

**Output:** `brain/business.md`, from `templates/brain/business.md`.

**Reads:** `templates/brain/business.md`, `brain/identity.md`, `onboard.interview_path` in `_askos/state.md`, and the company and brand rows per `lib/supabase.md`.

---

## Step 1: Greet and gate

Read `onboard.interview_path`. Do not ask for it again. If it is genuinely missing, ask once: "Quick check, do you want questions straight away or an example first? Type **interview** or **sample-first**", then write the answer back to state.

Say:

> "Business. What you sell and who buys it. About fifteen minutes. I already have some of it from your company record, so I will confirm those parts rather than ask.
>
> Type **go**."

Wait for **go**.

## Step 2: Project what Supabase already holds

**Do not ask for anything the company row already answers.** Resolve the company per `lib/supabase.md` and read `name`, `entity`, `industry`, `website_url`, `provisioned_at`, plus every `brands` row for that company.

Write those into the two projected blocks at the top of the template, exactly as the template lays them out, and leave the projection markers in place:

```markdown
<!-- projected from companies.id=<uuid> at <ISO timestamp>. Edit in Supabase, not here. -->
```

Then confirm out loud, once, in a single message:

> "From your record: **<name>**, entity **<ENT>**, <industry>, <url>, with brands <list>. That block is owned by the database, so a hand edit there gets overwritten. Everything below it is yours. Right so far? Type **yes**, or tell me what is wrong."

If something is wrong, fix it in Supabase through `/provision` in repair mode and reproject. Never fix it by typing over the projected block. Flow is one direction: Supabase writes down into `brain/`, never the reverse.

If no brands row exists, leave the brands table with a single row reading "none yet" and mention that `/brand` adds them later.

## Step 3: The interview

Twelve questions, one message each. Skip any question the projected block already answered.

1. "Describe the business to a smart friend. One paragraph, no jargon."
2. "What are your live offers? For each: name, price, what is included, who it is for." Map each to a product class from `templates/products.template.md` and use those exact words in the table, because ticket routing depends on them.
3. "Which one of those actually pays the bills right now?"
4. "Describe your ideal customer in one sentence. Role, stage, and the thing that makes them buy now rather than someday."
5. "Who is not a fit? The ones you turn away."
6. "What are the top three things they complain about? Their words, not yours."
7. "What are the top three objections you hear before someone buys, and how do you answer each?"
8. "Where does revenue actually come from today, and roughly what share each?"
9. "Where do you want it coming from in twelve months?"
10. "Next ninety days: revenue goal, audience goal, and the one thing that must ship."
11. "What work eats your week that should not? Name three and roughly how many hours each." This list is what `/level-up` and `/wf-map` read first, so push for real numbers.
12. "What is off limits? Claims you cannot make, competitors you will not name, topics you stay out of."

Keep the ideal customer section to four lines. The long version belongs in the Audience-and-offer phase, and duplicating it here means two copies that drift.

## Step 4: Draft, review, save

Fill the template. Quote the client on pains and objections; paraphrase loses the words that make copy work. Show as a code block, iterate until they type **looks good**, and clear every `~~placeholder` before saving.

Save to `brain/business.md`.

## Step 5: Log

```
### YYYY-MM-DD - Business built

- **What we worked on:** Built `brain/business.md`. Projected the company and brand rows from Supabase.
- **Files touched:** `brain/business.md`.
- **Decisions made:** Ideal customer: <quote>. Offer that pays the bills: <name>. Ninety-day priority: <quote>.
- **Open loops:** <anything they said they would revisit, or "none">
- **Next time do:** Voice phase.
```

Then run the archive check per `lib/archive-rule.md`.

## Step 6: State update

- `phases.business.status: complete`
- `next_phase: voice`

## Step 7: Hand off

Say:

> "Business done. Two of nine.
>
> Next is **Voice**, the file that protects how you sound. Claude reads it before writing anything in your name. About twenty minutes, and you will need at least three things you have actually written: emails, posts, a page of your site, anything real. Go find them before we start.
>
> Type **continue** to keep going, or **pause** to stop here."

Most clients should pause here and come back with samples in hand. Say so if they hesitate.
