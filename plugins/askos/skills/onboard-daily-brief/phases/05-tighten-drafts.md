# Phase 5: Tighten drafts

**Goal:** Put the Q8 draft selection rules into effect. The brief already drafts replies into Gmail Drafts; Q8 makes the selection explicit, testable, and tighter.

**Time:** about 15 minutes.

**Why it exists:** The default heuristic is "draft it if the reply is obvious". That works most mornings and fails unpredictably, which is the worst failure pattern there is, because the client stops trusting the good drafts too. Q8 replaces a judgment call with criteria that can be checked: which senders, which message types, how fresh, how many, and what is permanently off-limits. Same destination, sharper selection.

---

## What to say

> "Phase 5 sharpens your drafts. The brief has been drafting replies in your voice since the install. What we are changing is which emails get one.
>
> Right now a draft happens when the reply looks obvious. That is fuzzy. Q8 makes it explicit: which emails, which never, what tone, what format.
>
> The rule stands: **Claude drafts. You approve. You send.** Sending stays blocked. We are not unblocking it, this week or ever."

---

## Step 1: re-confirm sending is blocked

> "Open your Gmail connector permissions. Confirm sending email is still blocked. Tell me when you have checked."

Wait for the answer. If it has been unblocked for any reason since the install, have them re-block it before continuing. This one is not negotiable and it is not worth a conversation.

---

## Step 2: confirm Q8 is real

Open `brief-preferences.md` at Q8 and confirm all four parts have specific content:

- **When to draft:** explicit criteria, all of which must be true
- **When not to draft:** explicit exclusions
- **Tone:** references `brain/voice.md` and says how to match the sender
- **Format:** plain text, a paragraph ceiling, a sign-off rule

If Q8 came out thin in Phase 1, tighten it now with the Q8 Stuck prompt before running anything.

---

## Step 3: confirm `brain/voice.md` is sharp

Drafts are written from `brain/voice.md`. Open it and confirm it has:

- Banned phrases, the specific words this person never uses
- Sentence rhythm preferences
- Sign-off rules
- At least one strong versus weak example

A thin voice file produces generic drafts no matter how good Q8 is. If it is thin, spend the time here: pull five of the client's real sent emails, name the patterns out loud, and write them down.

This is the single biggest factor in draft quality. Q8 controls which emails get drafted. `brain/voice.md` controls how the drafts sound. A client who complains that drafts "do not sound like me" has a voice file problem, not a Q8 problem.

---

## Step 4: run the brief

Have the client run `morning-brief`. Drafts now use Q8 rather than the old heuristic:

```
## Drafts ready for review (in Gmail Drafts)
- Reply to Jenny re: moving the retainer conversation to 10 AM, agreeing and setting an agenda
- Reply to Mike re: PR #47, confirming review timing
```

Zero drafts because nothing met the Q8 criteria is correct behavior, not a bug. The section is omitted rather than left empty.

---

## Step 5: read every draft cold

> "Open Gmail, click Drafts, and read each one the way you would read it if someone else wrote it."

Score each with the client:

| Score | Meaning |
|---|---|
| Send as-is | Rare on the first run |
| Light edits | Good, the draft saved most of the work |
| Heavy edits | Acceptable, still faster than a blank page |
| Scrap | Bad, the draft cost time |

**Target:** at least two of the drafts at light edits or better.

If two or more are scrap-quality, the fix is usually one of four things:

| Symptom | Fix |
|---|---|
| Voice is off | `brain/voice.md` is thin. Add three to five explicit do and do-not examples pulled from real sent mail. |
| Wrong emails getting drafted | Tighten the Q8 exclusions to name the type that produced the bad draft. |
| Too long | Add a hard ceiling to Q8 format: "maximum three sentences for routine replies." |
| Invented facts | Add to Q8 exclusions: "never draft anything requiring numbers, dates, or pricing I have not pre-authorized." |

Tune, re-run, read again. Repeat until two of three drafts clear light edits.

---

## Step 6: confirm nothing was sent

Have the client open Sent in Gmail and confirm none of the drafts are there.

If one was sent, stop this entire install. Audit the Gmail connector permissions immediately. There should be no path from this system to a sent message; if a send happened, something is misconfigured at a level below this skill and it needs to be found before anything else continues.

---

## Step 7: the six-month test

Read this to the client, out loud, in full:

> "In six months your drafts will be hitting light edits or better most days. You will be tempted to turn on auto-send for known senders only. Do not.
>
> In six months your business has new clients, new contractors, new vendors. A known-sender filter that is safe today is a hole tomorrow, the first time someone spoofs a domain you trust. And the draft step is not only protecting you from a bad model, it is protecting you from your own rushed mornings.
>
> The block stays. That is the deal."

This is the moment to say it, while the drafts are new and good and the client is impressed. Six months from now nobody is having this conversation.

---

## Verification

- [ ] Sending is blocked in the Gmail connector and the client has confirmed it
- [ ] All four parts of Q8 are specific
- [ ] `brain/voice.md` has explicit voice rules and at least one worked example
- [ ] The brief lists drafts, or correctly omits the section when nothing qualified
- [ ] Drafts are in Gmail Drafts and Sent is unchanged
- [ ] At least two drafts are light edits or better
- [ ] Nothing was auto-sent

---

## State update

In `_askos/state-daily-brief.md`: stage `"5"` status to `complete`, `next_phase: 6`, stamp `last_session`.

Append to `projects/daily-brief/memory.md`: date, "Phase 5 complete. [N] drafts generated, [M] usable on the first pass, [K] tuning iterations on Q8 and voice.md."

---

## Pause point

> "Phase 5 complete. You are 83 percent through. One phase left. Phase 6 puts the brief on a schedule and starts the seven-day calibration loop: about 25 minutes of setup, then a week of two-minute check-ins. Type **continue** when ready."

On **continue**, load `phases/06-schedule-calibrate.md`.
