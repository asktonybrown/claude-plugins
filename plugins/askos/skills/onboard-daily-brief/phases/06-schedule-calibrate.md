# Phase 6: Schedule and calibrate

**Goal:** Put `morning-brief` on a weekday schedule, seed the 7-day calibration loop, run the integrated test, and close the install.

**Time:** about 25 minutes of setup, then seven mornings of two-minute check-ins.

**Why it exists:** A brief that does not run on a schedule is not a brief, it is a command the client eventually stops typing. A brief that is never scored drifts, because the business changes and the filters do not.

---

## What to say

> "Phase 6 is two things. First we schedule the brief so it fires every weekday at your time without being asked. Second we start a seven-day calibration loop: each morning you read the brief and mark it HIT, MISS, or EXTRA with a one-line note. On day eight we run `/tune-up daily-brief`, which reads your seven days of scoring and proposes specific edits.
>
> Do not skip the calibration. It is 60 seconds a day and it is the difference between a brief you still read in March and one you stopped opening in February."

---

## Step 1: schedule the brief

Create the scheduled task:

- **Name:** Daily brief
- **Runs:** `morning-brief`
- **Time:** the time from the client's preferences file
- **Days:** the days from their preferences file
- **Timezone:** set explicitly to their local timezone, never inherited from the machine
- **Notify:** on

Have the client confirm the task appears in their scheduled tasks list with a next-fire time. If that time looks wrong by a few hours, the timezone was inherited rather than set. Set it explicitly.

Two facts from `lib/multica.md` that the client should hear once, in plain words:

> "Two things about scheduled runs. They do not retry: if something times out at 6:02 one morning, there is no brief that day. And nothing tells you when a run fails, so a broken schedule looks exactly like a quiet week. That is why the brief writes to your Drive folder every time and why the score column matters: a blank row is how you notice."

The scheduled run is headless. It builds the brief, saves it, logs, and stops. It asks nothing and sends nothing. Drafts still go to Drafts.

---

## Step 2: seed the calibration table

Open `projects/daily-brief/memory.md` and add the table at the top:

```markdown
## 7-day calibration loop

| Day | Date | HIT / MISS / EXTRA | Note |
|---|---|---|---|
| 1 | <date> | | |
| 2 | <date> | | |
| 3 | <date> | | |
| 4 | <date> | | |
| 5 | <date> | | |
| 6 | <date> | | |
| 7 | <date> | | |
```

Define the scores with the client:

| Score | Means |
|---|---|
| **HIT** | The brief surfaced exactly what mattered. Nothing important missed, no noise. |
| **MISS** | Something mattered and the brief did not surface it. They had to go find it. |
| **EXTRA** | The brief surfaced noise they scanned past. |

> "One line a morning. For example: 'Day 1, MISS, missed the Stripe failure notice because the sender was spelled wrong in my always-matter list.' Sixty seconds. After seven days we look at the pattern, not at any single day."

A single bad morning means nothing. Three MISSes that all trace to the same filter mean everything, and that is only visible in a table.

---

## Step 3: the integrated test

Run `morning-brief` one more time by hand and walk every section with the client:

- Priority line: one sentence, points at a highlight, matches the Q7 tone
- Calendar: real events, skip rules respected
- Urgent inbox: clean, always-matter senders present, no never-matter noise
- Team comms: eight items or fewer, filtered, platform-tagged
- Tasks: Today section, unchecked only, in order, tags rendering
- Quick wins: specific, or correctly omitted
- Drafts: in Gmail Drafts only, Q8 selection applied, Sent unchanged

All seven pass and the brief is shippable. Any one fails and you go back to the phase that owns it rather than patching it here.

---

## Step 4: hand over the loop

> "For the next seven weekdays:
>
> 1. The brief fires at [time].
> 2. Read it. Two minutes.
> 3. Open `projects/daily-brief/memory.md` and fill in today's score with a one-line note. Sixty seconds.
> 4. Open Gmail Drafts, edit and send whatever is worth sending.
> 5. Get on with your day.
>
> On day eight, run `/tune-up daily-brief`. It reads your seven days, finds the patterns, and proposes specific edits to your preferences file. You approve or reject each one."

This part is asynchronous. The phase script ends here; the loop runs in the client's mornings, not in this session.

---

## Step 5: close the install

In `_askos/state-daily-brief.md`:

- stage `"6"` status to `complete`
- `daily_brief_complete: true`
- stamp `last_session`

Append to `projects/daily-brief/memory.md`: date, "Phase 6 complete. Scheduled task live: [time], [days]. Seven-day calibration started."

Append one line to `brain/memory.md` recording the completed install and the schedule, then run the archive check per `lib/archive-rule.md`.

---

## Verification

- [ ] The scheduled task is live with the correct time, days, and an explicitly set timezone
- [ ] A next-fire timestamp is showing
- [ ] `projects/daily-brief/memory.md` has the calibration table seeded
- [ ] The client understands the HIT, MISS, EXTRA ritual and where to write it
- [ ] The integrated test passed all seven section checks
- [ ] `daily_brief_complete: true` in the state file
- [ ] `brain/memory.md` has the closing entry

---

## Final message

> "Daily brief expansion complete. Tomorrow at [time] it fires on its own. Read it, score it, and on day eight run `/tune-up daily-brief` so I can propose changes based on what the log actually says rather than what either of us guesses.
>
> The brief stops being a feature and starts being a habit somewhere around day twelve to eighteen. That is usually when people stop checking email at 6 AM.
>
> If a brief comes out noisy or broken, re-run `/onboard-daily-brief`. It resumes here and we diagnose."

---

## Pause point

There is none. This is the last phase. The client's next interaction with this project is tomorrow's brief firing on its own, or `/tune-up daily-brief` on day eight.
