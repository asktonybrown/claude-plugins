# Phase 1: Extend preferences

**Goal:** Append five new sections, Q4 through Q8, to the bottom of `projects/daily-brief/brief-preferences.md`. Leave everything the Cadence phase of `onboard` already wrote exactly as it is.

**Time:** about 25 minutes.

---

## What not to do

The client's `brief-preferences.md` already carries these sections:

- When the brief fires
- Inbox rules
- Calendar rules
- Priority line
- Draft replies
- Format preferences
- What to archive

**Do not rewrite them. Do not reorder them. Do not tidy them.** They already work, and Phase 2 verifies the brief still renders clean before anything new gets stacked on top. If those sections move, Phase 2 cannot tell whether a problem came from the append or from something you changed.

You are appending below a `---` divider. Nothing above it changes.

---

## How to run this phase

Open the file, scroll to the bottom, append a `---` divider and a `# Daily brief expansion` heading, then work the five questions in order.

For each question:

1. Ask it using the framing in the script.
2. Specific answer: write it into the file, move on.
3. Vague answer: use the Stuck prompt to push for specifics.
4. Still vague: show the matching section of `samples/daily-brief-prefs-additions.md` if that file is present.
5. Still stuck: draft a starter from `brain/business.md` and let them edit it.

One question at a time. Never let a vague answer slide.

---

## Q4: team comms rules

> "This section is platform-agnostic. Fill in only the platforms you actually use: Slack, Discord, Telegram, Teams, whatever. For each one, two lists. First, which channels, servers, or chats should the brief watch for unread messages and mentions in the last 24 hours? Second, how should direct messages be treated? Three buckets: surface, people you always want to hear from; filter, bots and people you never need; count-only, everyone else."

Only fill in platforms the client uses. Skip the rest entirely; there is no need to write "none".

**Specific, Slack:**

```
### Slack
- Channels to monitor: #acme-team, #brightstack-build, #urgent
- DM treatment:
  - Surface: Mike, Lisa, all current paying clients
  - Filter: Slackbot, GitHub, Linear, Loom
  - Count-only: everyone else
```

**Specific, Discord, for a community business:**

```
### Discord
- Servers and channels: Cohort server, #questions and #announcements; YouTube Community, #superfans
- DM treatment:
  - Surface: co-instructors
  - Filter: MEE6, Wick
  - Count-only: everyone else
```

**Specific, Telegram:**

```
### Telegram
- Chats to monitor: Founders Roundtable (group), one-to-ones with Anna and Ben
- Group rules: surface mentions only, group chatter is too noisy to count
```

**Too vague:** "anything unread". In a busy workspace that returns over a hundred items and the section becomes unreadable, which means it gets ignored, which means the whole phase was wasted.

**Stuck prompt:** "List the platforms you have connected. For each, list the channels that had unread messages in the last 24 hours, with counts. Now cross out the ones that are noise. What is left is your monitor list."

If a connector is not live yet for a platform they want, capture the answers anyway. Phase 3 wires the connectors and reconciles what is configured against what is actually connected.

---

## Q5: task file rules

> "Your task list lives in `projects/daily-brief/today.md`. You maintain it, the brief reads it. How do you want it formatted? When do you update it? What should surface in the brief and what should stay out?"

**Specific:** "Update Sunday night for the week, tweak each morning. Markdown checklist. Today's tasks at the top, a parking lot for the rest of the week below. Surface only unchecked items under Today, in the order I wrote them. Render `[QUICK WIN]` and `[OVERDUE]` tags inline. Never surface anything from the parking lot."

**Too vague:** "you decide what is important". That defeats the point. The brief should not need a conversation to work out what today is about.

**Stuck prompt:** "I will draft a starter `today.md` with three tasks for today and five for the week. You edit it in Phase 4."

Do not create `today.md` in this phase. Phase 4 does that. Capture the format preference only.

---

## Q6: the 90-day outcome

> "What is the one business outcome you are measuring everything against for the next 90 days? This becomes the brief's ranking lens. When two items compete for the top of the page, the one closer to this outcome wins."

**Specific:** "Sign three new retainer clients at 4,997 by August 1. Anything that moves a prospect closer to a signature outranks everything else. Operations comes second, internal admin last."

**Too vague:** "grow the business". Not measurable, not time-bound, ranks nothing.

**Stuck prompt:** "Read `brain/business.md`, pull the top three priorities out of it, and pick the one that gets to be the ranking lens for the next 90 days. Only one. A lens that focuses on three things is a window."

---

## Q7: priority line tone

> "You already have a priority line, one sentence at the top of the brief. This sharpens it. Should it point at one of the items below it? What tone: coach, chief of staff, blunt friend? Give me at least one example sentence that lands and one that misses."

**Specific:** "Chief of staff. One sentence. Must reference something already in the brief. Direct, slightly blunt, no hedging. Lands: 'Address the scope creep with Jenny before the retainer call.' Misses: 'Focus on what matters today.'"

**Too vague:** "make it motivational". Wrong job for this tool. The brief is a status report, not a poster.

**Stuck prompt:** "Here are three versions of the same priority line, one coach, one chief of staff, one blunt friend. Pick the one that sounds like someone you would keep employed."

The brief uses this specification when Q7 is present and falls back to the existing default when it is not.

---

## Q8: stricter draft rules

> "The brief already drafts replies, but only for the ones it judges obvious. That is fuzzy. Tell me explicitly: when should a draft happen, when should it never happen, what tone, what format?"

**When to draft, specific:** "The email is on my always-matter list, it asks a question or invites a meeting, and it has not been replied to in 24 hours. Maximum three drafts per brief."

**When not to draft, specific:** "Anything where I am unsure what I want to say. Anything needing numbers or decisions only I can authorize. Anything longer than four paragraphs. First contact from an unknown sender. Legal, compensation, hiring, firing."

**Tone, specific:** "Use `brain/voice.md`. Match the sender's energy: formal client gets formal, casual contractor gets casual."

**Format, specific:** "Plain text, no markdown, maximum four paragraphs, sign-off per `brain/voice.md`."

**Too vague:** "whatever you think makes sense". Q8 exists precisely to replace that.

**Stuck prompt:** "Look at your last 20 sent emails. Find three replies that were obviously draftable and three that needed your full attention. The difference between those two piles is your Q8."

---

## Verification

Open the file and confirm:

- [ ] The existing sections above the divider are unchanged
- [ ] A `---` divider separates them from the new block
- [ ] Q4 has at least one platform with named channels and explicit DM treatment
- [ ] Q5 has format, update timing, what surfaces, and what does not
- [ ] Q6 is measurable and time-bound
- [ ] Q7 has a tone and at least one example that lands
- [ ] Q8 has when to draft, when not to draft, tone, and format

If anything is soft, go back to it. Phase 2 verifies the brief still reads everything correctly, and it cannot verify a specification that does not exist.

---

## State update

In `_askos/state-daily-brief.md`: stage `"1"` status to `complete`, `next_phase: 2`, stamp `last_session`.

Append to `projects/daily-brief/memory.md`: date, "Phase 1 complete. Q4 to Q8 appended to brief-preferences.md."

---

## Pause point

> "Phase 1 complete. You are 17 percent through. Your preferences file now carries five new sections. Phase 2 runs the brief once and confirms the existing sections still come out clean now that we have appended to the file. About 15 minutes. Type **continue** when ready, or **pause** to stop here."

On **continue**, load `phases/02-verify-baseline.md`.
