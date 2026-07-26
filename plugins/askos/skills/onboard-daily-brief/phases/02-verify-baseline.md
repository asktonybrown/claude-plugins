# Phase 2: Verify baseline

**Goal:** Run `morning-brief` once with the extended preferences file and confirm the existing sections still render clean before any new source is switched on.

**Time:** about 15 minutes.

**Why it exists:** Five sections were just appended to a file the brief reads on every run. The new sections are not surfaced yet, Phases 3 to 5 do that, but a malformed append can break the parse of everything above it. If the foundation cracked, fix it now rather than three phases later with two new sources layered on top and no way to tell which one is at fault.

---

## What to say

> "Phase 2 is the first run after extending your preferences. We run the brief and confirm the sections you already had, priority, calendar, urgent inbox, quick wins, drafts, still come out clean. We are not adding team comms or tasks yet. We are only checking that nothing broke when we appended.
>
> Ready to run it?"

---

## Step 1: run the brief

Have the client invoke `morning-brief`.

At this stage the brief contains:

- Priority line, one sentence at the top
- Today's calendar
- Urgent inbox, three to five items
- Quick wins, under 15 minutes each
- Drafts ready for review, in Gmail Drafts

No team comms section: Phase 3 activates that. No tasks section: Phase 4 activates that.

The brief saves to `outputs/daily-brief/YYYY-MM-DD-brief.md` and to Drive per `lib/output-contract.md`.

---

## Step 2: diagnose the output

Open the brief with the client and work through the five checks.

**Priority line.** Is it one sentence? Does it point at something else in the brief, or is it generic? Does the tone match Q7?

A generic priority line ("focus on growth today") means the Q7 examples are too soft. Go back and sharpen them; this is the one line most clients actually read.

**Calendar.** Are today's real meetings there? Is anything showing that the calendar rules say to skip? Are the prep notes useful or filler?

Filler prep notes mean the brief is reaching. Tighten the calendar rules: only attach a prep note when there is a recent email thread or a meeting brief file to attach it from.

**Urgent inbox.** Are the always-matter senders accounted for if they wrote in the last 72 hours? Is anything from the never-matter list leaking through? Is the count between three and five?

More than five means the filters are too broad. Fewer than three, on a normal day, means they are too narrow.

**Quick wins.** Are they genuinely under 15 minutes? Are they specific enough to act on?

Vague quick wins mean the brief is padding. An empty quick wins section is better than a wrong one; say so.

**Drafts.** Are there drafts in Gmail Drafts? Are they replies to actual items in this brief? Read each one: would the client send it with light edits, heavy edits, or scrap it?

Q8 is written but the brief may still be applying the older, looser draft logic on this run. Phase 5 is where drafts get properly sharpened. For now, confirm only that drafting happens at all and that the drafts land in Drafts.

---

## Step 3: re-run after any fix

If the client edited a section based on Step 2, run the brief again and confirm the problem is gone.

Same-day runs overwrite `outputs/daily-brief/YYYY-MM-DD-brief.md`. Yesterday's brief moves to `projects/daily-brief/archive/`.

---

## Step 4: confirm the global log is being written

Open `brain/memory.md`. The brief appends an entry on every run: date, event counts, urgent inbox count, drafts created, the top priority quoted.

If entries from the test runs are there, logging works. If not, the brief is producing output that nothing records, and that has to be fixed before it goes on a schedule in Phase 6.

`projects/daily-brief/memory.md`, the calibration log, will still be nearly empty at this point. It starts filling once the helper runs in Phase 3 and once scoring begins in Phase 6. That is expected, not a failure.

---

## Verification

- [ ] `morning-brief` ran with no errors
- [ ] The brief file exists at `outputs/daily-brief/<today>-brief.md`
- [ ] Priority line is one sentence and points at something in the brief
- [ ] Calendar shows today's real meetings and respects the skip rules
- [ ] Urgent inbox shows three to five items, always-matter senders present, no never-matter noise
- [ ] Quick wins are specific, or the section is correctly empty
- [ ] Drafts are in Gmail Drafts and Sent is unchanged
- [ ] `brain/memory.md` has at least one entry from these runs

If any check fails, tune the relevant section and re-run. Do not pass this phase with a noisy baseline: every phase after this one adds to the page, and a brief that is already too long only gets worse.

---

## State update

In `_askos/state-daily-brief.md`: stage `"2"` status to `complete`, `next_phase: 3`, stamp `last_session`.

Append to `projects/daily-brief/memory.md`: date, "Phase 2 complete. Baseline renders clean after the append. [N] tuning iterations."

---

## Pause point

> "Phase 2 complete. You are 33 percent through. The foundation holds. Phase 3 turns on team comms, about 15 minutes. Type **continue** when ready, or **pause** to stop here."

On **continue**, load `phases/03-add-comms.md`.
