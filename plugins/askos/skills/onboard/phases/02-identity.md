# Identity

**What this phase does:** Builds the first file in `brain/`: who the operator is, what the company is, what it stands for, and how they want to be spoken to. Every other skill reads this file, so it is the one that stops output sounding like it came from nobody in particular.

**Time:** 15 minutes.

**Output:** `brain/identity.md`, from `templates/brain/identity.md`.

**Reads:** `templates/brain/identity.md`, plus the resolved company row per `lib/supabase.md` if one exists.

**Also sets `onboard.interview_path`,** which the Business, Voice, and Audience-and-offer phases read so nobody is asked the same thing twice.

---

## Step 1: Greet and offer the two routes

This is the only phase that offers the choice. Say:

> "Identity. The first of nine files that teach Claude your business. About fifteen minutes.
>
> Two ways to do all of them.
>
> **Interview** means I ask one question at a time and we build each file together. Best if you like thinking out loud.
>
> **Sample-first** means I show you what a finished file looks like before I ask you anything, so you can see the shape. The interviews then go faster because you know where each answer lands.
>
> Type **interview** or **sample-first**."

Wait. Record the answer in `onboard.interview_path` immediately, before asking anything else. If you lose it, later phases start re-asking, which is the exact irritation this field exists to prevent.

## Step 2: Sample-first only

If they chose **sample-first**, show the shape before any questions. For each of `identity`, `business`, `voice`, use the worked example in `samples/` where one exists, and otherwise show the template from `templates/brain/` with its `~~placeholder` lines and one line under each section describing what a good answer looks like. Do not invent a fictional client and present their invented numbers as real.

Then say:

> "That is the shape. Now we fill in yours. Type **go**."

Wait for **go**. On the **interview** route, skip this step entirely and go straight to Step 4.

## Step 3: Confirm what is already known

If a company row resolved, do not ask for anything it already holds. Read `companies.name`, `entity`, `industry`, `website_url` per `lib/supabase.md` and confirm in one message:

> "I have you as **<name>**, entity code **<ENT>**, <industry>, <url>. Right? Type **yes**, or tell me what to change."

A correction goes back to Supabase through `/provision` in repair mode, not into this file by hand. Say that in one line if they correct something.

## Step 4: The interview

Ten questions, one message each. Read `templates/brain/identity.md` for the section each answer lands in.

1. "What should I call you in conversation, and what are your pronouns?"
2. "Where are you based, what time zone, and which languages do you work in?"
3. "What does the company exist to do? One sentence, in words a customer would recognize."
4. "Where does this go in three years if it works?"
5. "Why you, why this, why now? Not the marketing answer, the one you would give a friend."
6. "Three to five values. Write each one as a behavior, not a noun, so I can tell when a draft breaks it."
7. "What tone should I use with you, and how long do you want answers by default?"
8. "What should I do without asking, and what should I always ask about first?"
9. "When you are wrong, how do you want me to say so?"
10. "What do you never want to see from me? Emoji, hype, apologies, restating your question back at you, that sort of thing."

If an answer is thin, ask one follow-up and move on. A short honest answer beats a long invented one.

## Step 5: Draft, review, save

Fill the template with their words, not your paraphrase, and quote them wherever the wording is theirs. Show it as a code block. Iterate until they type **looks good**.

**Every `~~placeholder` must be gone before you save.** A file that looks complete but is not caps the Context score at 8 per `reference/4-cs-framework.md`, and every downstream skill trusts it anyway. If they genuinely have no answer for a field, write what is true, for example "not decided yet", rather than leaving the placeholder in.

Save to `brain/identity.md`.

## Step 6: Log

```
### YYYY-MM-DD - Identity built

- **What we worked on:** Built `brain/identity.md` on the <interview|sample-first> route.
- **Files touched:** `brain/identity.md`.
- **Decisions made:** Role: <quote>. Values: <list>. Ask-or-act line: <quote>.
- **Open loops:** <anything they said they would revisit, or "none">
- **Next time do:** Business phase.
```

Then run the archive check per `lib/archive-rule.md`.

## Step 7: State update

- `phases.identity.status: complete`
- `interview_path: <interview|sample-first>`
- `next_phase: business`

## Step 8: Hand off

Say:

> "Identity done. One of nine `brain/` files filled.
>
> Next is **Business**: what you sell, who buys it, where the money comes from, and the ninety-day priorities. About fifteen minutes, and I will skip anything your company record already holds.
>
> Type **continue** to keep going, or **pause** to stop here."
