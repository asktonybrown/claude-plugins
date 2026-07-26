# Audience and offer

**What this phase does:** Builds the two files every piece of copy pulls from: what is actually going on inside the customer's head, and how the signature offer is put together. It is the last phase of the install and the longest one.

**Time:** 35 minutes, or two sittings of roughly 20 and 15.

**Output:** `brain/audience.md` and `brain/offer.md`, from `templates/brain/audience.md` and `templates/brain/offer.md`.

**Reads:** both templates, `brain/business.md`, `brain/voice.md`, `templates/products.template.md`, and `onboard.interview_path`.

---

## Step 1: Warn about the length, then offer the split

Do not open this phase the way the others open. Say the cost first:

> "Audience and offer. This is the longest phase in the install, about thirty-five minutes, and it asks harder questions than the rest: not what your customer says they want, but what they are afraid of and what they would never admit on a group call. Vague answers here produce vague copy forever, because every draft after this pulls from these two files.
>
> Two ways to do it.
>
> **Both now**, about thirty-five minutes in one go.
> **Split it**, audience today at roughly twenty minutes, offer next time at roughly fifteen. The audience file is the one that makes the offer file easy, so this order works.
>
> Type **both now** or **split it**."

Wait. On **split it**, run part one, then stop cleanly at the boundary in Step 5 and resume at part two next session. Record which half is done in `phases.audience-offer.status` as `in_progress`, with a note of which file remains.

Read `onboard.interview_path`. On the sample-first route, show the template shape for each file before asking anything, as the Identity phase did.

---

# Part one: audience

## Step 2: Set the rule before the first question

Say:

> "One rule for this half. Answer in your customer's words, not yours. If you have sales call recordings, DMs, or support tickets, open them now and quote from them. A sentence you invented reads like marketing. A sentence they said reads like the truth, and it is the difference between copy that converts and copy that sounds like everyone else's."

If they serve two genuinely different audiences, do the strongest one now. A second profile goes in `brain/audience-2.md` later, noted in `brain/business.md`. Do not average two audiences into one file; the average describes nobody.

## Step 3: The audience interview

Ask one at a time. Push for quotes on the first four.

1. "Name this segment in a few words, and tell me roughly what share of revenue they are."
2. "What do they complain about out loud? Four things, their words."
3. "How does the problem make them feel? Feeling words, not problem words."
4. "What do they say they want when you ask them directly? Three things."
5. "How do they want to feel on the other side? This is the part they actually pay for."
6. "What have they already tried? Describe the approach as a category, not a competitor's name."
7. "Why did that make sense at the time, and where exactly does it break?"
8. "What do they want but would not say out loud on a group call?"
9. "What are they worried about at two in the morning?"
10. "What makes them angry? Useful for hooks, so be accurate rather than dramatic."
11. "What do they ask you for, and what do they actually need? Say the gap plainly, and why they cannot see it."
12. "If they change nothing, what does it cost them in three months, in twelve, and what do they lose that they cannot get back?"
13. "What do they call the problem, what do they call the solution, and which words make them switch off?"

If an answer comes back as marketing language, say so and ask again: "That is how you would describe it. How would they?"

## Step 4: Draft, review, save

Fill `templates/brain/audience.md`. Quote verbatim wherever you can. Show as a code block, iterate until they type **looks good**, clear every `~~placeholder`, and save to `brain/audience.md`.

## Step 5: The split point

If they chose **split it**, stop here:

> "That is the audience file done, and it is the harder of the two. The offer file is about fifteen minutes and it will go faster now, because half of it is answering the audience file.
>
> Say **continue onboarding** when you want to finish."

Log part one, set `phases.audience-offer.status: in_progress` with a note that `brain/offer.md` is outstanding, and stop. Do not advance `next_phase`.

Otherwise carry straight on.

---

# Part two: offer

## Step 6: The offer interview

Say: "Offer. Fifteen minutes, and it is mostly about the one thing you sell most."

One offer per file, the signature one. Claude assumes this is what is being sold unless told otherwise. Ask one at a time:

1. "What is the method called? If it is an acronym, what do the letters stand for?" If it has no name, say why that matters in one sentence: an unnamed process is a service, a named one is an asset you can sell twice. Then help them name it.
2. "What is the format? Cohort, sprint, self-paced, done-with-you."
3. "The big promise, in one sentence. Specific outcome, specific time frame, specific person, no hedging."
4. "Who is it not for?"
5. "What does success look like on the last day, in something you could observe?"
6. "The three phases. For each one: a name you would put on a slide, the belief it installs, what actually happens and how long it takes, what they walk away holding, and what goes wrong if they skip it." Ask about one phase per message. This is three messages, not one.
7. "How is it delivered, on what cadence, and where does the material live?"
8. "What is the client's own time commitment each week?"
9. "What catches someone who falls behind? Async channel, live support, templates, accountability, and who a stuck client reaches."
10. "Price, payment options, guarantee in its exact wording, and the refund rule you will actually honor."
11. "What happens after it ends?"

Then fill the taxonomy table from `templates/products.template.md`, using the exact class codes so tickets, Drive folders, and Freedcamp projects route correctly. If the offer does not fit one class cleanly, it is probably two offers; say so and split it rather than inventing a code.

The support mechanisms section is not filler. An offer without them has a refund problem rather than a marketing problem, so do not let the client wave it through.

## Step 7: Draft, review, save

Fill `templates/brain/offer.md`, show as a code block, iterate until they type **looks good**, clear every `~~placeholder`, and save to `brain/offer.md`.

Then cross-check against `brain/business.md`: the offer named here should be the one listed there as paying the bills, and the price should match. If they disagree, ask which is right and fix the other. Two files disagreeing about the price is the kind of quiet error that ends up in a proposal.

## Step 8: Log

```
### YYYY-MM-DD - Audience and offer built

- **What we worked on:** Built `brain/audience.md` and `brain/offer.md`. All nine brain files now hold real content.
- **Files touched:** `brain/audience.md`, `brain/offer.md`.
- **Decisions made:** Segment: <label>. What they actually need versus ask for: <quote>. Method name: <name>. Big promise: <quote>. Price: <price>.
- **Open loops:** <e.g. second audience profile outstanding, or "none">
- **Next time do:** Run `/audit` to see the score move, then `/staff` when you want AI employees.
```

Then run the archive check per `lib/archive-rule.md`.

## Step 9: State update

- `phases.audience-offer.status: complete`
- `next_phase: null`

Leave `onboard.install_complete` as it is; the Verify phase already set it.

## Step 10: Close

Re-run `/audit` so they see the number move, then say:

> "All nine `brain/` files are filled and the install is finished. Your score went from <baseline> to <new>.
>
> Two things from here. The morning brief and the weekly tune-up run on their own, so the system improves whether or not you think about it. And Stage 6 is now unlocked: `/staff` turns the gaps you named in the Org phase into AI employees that own an outcome. Start with `/wf-map`, and only when you have used the daily habit long enough to know what actually eats your week.
>
> Nothing else to type. Go and use it."

Do not add a summary after that line. The install is over.
