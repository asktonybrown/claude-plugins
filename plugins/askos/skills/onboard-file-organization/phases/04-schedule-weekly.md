# Phase 4: Schedule weekly

**Goal:** Wire the weekly plan-only tidy, the monthly `_review/` audit, and the four-week calibration window. Test the schedule with a short-interval run rather than waiting until Friday.

**Time:** about 20 minutes of setup. Then about 3 minutes a week to approve a plan and about 5 minutes a month to walk the audit.

---

## What to say

> "Phase 4 turns this into a habit. Three things go on the calendar.
>
> One: a weekly tidy. Friday at 5 by default. It runs the scan and writes the plan. That is all it does. You open it whenever, Monday morning works fine, read it, approve, and execution happens then.
>
> Two: a monthly `_review/` audit on the first of the month. It reports how many tidies ran, how many files are sitting in `_review/`, what is older than 30 days, and any pattern in what you have been rejecting.
>
> Three: a four-week calibration window. After each of the next four approvals I ask you one question about what you rejected and why. After four weeks the question turns itself off.
>
> The rule that never changes: **scheduled runs plan only. They never execute.** Auto-execute is forbidden, this week and after a year of perfect runs. Five seconds to reject a bad plan against an afternoon to unpick bad moves, with nobody watching at the time. That asymmetry does not improve with familiarity.
>
> Type **go** when ready."

---

## Step A: pick the schedule

> "Default is Friday at 5 p.m. local. End of week is when Downloads has collected the most and your attention is already in cleanup mode. Other choices that work:
>
> - Sunday evening: plan Sunday, approve Monday morning
> - Monday 7 a.m.: plan early, approve at 9 with coffee
> - Wednesday midday, if Downloads fills fast
>
> Whichever you pick, the approval should land in a window when you reliably open your workspace. What works?"

Capture the day and time. Confirm which allow-zone the weekly run targets, normally the first entry in `safe-zones.md`.

Set the timezone explicitly. A schedule that inherits the machine timezone fires an hour off twice a year and nobody connects the two events.

---

## Step B: wire the weekly task

Create the recurring task that runs `tidy-downloads` at the chosen day and time, with these constraints written into the task spec:

- The scheduled run performs the scan and plan only, Steps 1 to 7 of the skill.
- It writes the plan to `projects/file-organization/plans/tidy-plan-YYYY-MM-DD-HHmm.md` and to Drive per `lib/output-contract.md`, in `Ops/tidy-plans/`, so the client can read it from a phone.
- **It does not execute any move under any circumstance.** There is no scheduled auto-execute option, no flag that enables one, and building one is a critical safety violation rather than a feature.
- It appends to `projects/file-organization/memory.md`:

```markdown
## PLAN WAITING: <ISO timestamp>
- **Plan:** <local path>
- **Drive copy:** <drive_url>
- **Totals:** <N> files planned, <K> flagged for review.
- **Action required:** Open the plan, reply APPROVE ALL, REJECT, or EDIT.
```

Per `lib/multica.md`, create the task so a record exists on the board before the work runs. A run that leaves nothing behind cannot be reviewed after the fact, and after-the-fact review is the only oversight a headless run gets.

Tell the client the two facts that decide whether they notice a problem:

> "Scheduled runs do not retry, and nothing tells you when one fails. A broken schedule looks exactly like a quiet week. That is why the plan goes to Drive as well as to disk, and why the monthly audit counts how many runs actually happened against how many should have."

Confirm the task is saved and show the next firing time.

---

## Step C: notification

> "Two ways to know a plan is waiting. Pick either, both, or neither.
>
> One: email yourself. Subject 'Weekly tidy plan ready', body links the plan. **A draft only, never sent automatically**, exactly like the morning brief.
>
> Two: a startup nudge. Next time you open your workspace, the startup sequence reads `memory.md`, finds PLAN WAITING entries, and surfaces them. No nagging, just visibility."

Wire whichever they choose. Option one creates a Gmail draft and never sends. Option two appends a startup-prompt entry to their startup configuration.

---

## Step D: monthly `_review/` audit

Schedule a monthly task, first of the month at 8 a.m. local, that:

1. Reads `projects/file-organization/`.
2. Counts weekly tidies that ran against the number expected, files in `_review/unknown/`, files in `_review/duplicates/`, and the age distribution, flagging anything older than 30 days.
3. Looks for patterns in what the client has been rejecting, for example three rejected rows in a row that all wanted to move video files, which suggests a skip rule rather than three coincidences.
4. Writes the report to `projects/file-organization/reviews/YYYY-MM-tidy-review.md` and to Drive per `lib/output-contract.md`.

It reports. It does not fix anything and it does not move anything. Per `lib/multica.md`, a headless run that finds a broken configuration names it and stops; repair is a change, and changes are interactive.

Create `projects/file-organization/reviews/` if Phase 0 did not.

---

## Step E: the four-week calibration window

For the first four weekly tidies, after each approval and execution, ask exactly one question:

> "Looking at this week's plan against what you actually approved, was there a pattern? Anything I should propose changing?"

Write the answer to `projects/file-organization/calibration-log.md` with a date. After four weeks the prompt disables itself. The client can ask for a quarterly version later if they want one.

Set the calibration fields in the state file: `weeks_completed: 0`, `target_weeks: 4`, `next_check_due` four weeks out.

---

## Step F: test the schedule now

Do not wait until Friday to find out whether it works.

Schedule a one-time test run about ten minutes out. When it fires, verify four things:

1. The plan file was written to `projects/file-organization/plans/`, and the Drive copy exists.
2. **No files moved in the allow-zone.** Check by looking, not by asking. This is the check the whole phase exists for.
3. `memory.md` has a fresh PLAN WAITING entry.
4. If the email option is on, a draft is in Gmail Drafts with the right subject, and Sent is unchanged.

Then reply **REJECT** to the test plan so it does not sit there waiting to be approved by accident next week.

If any check fails:

> "[Name the failure]. Diagnosing: did the task fire at the right time, did it invoke `tidy-downloads`, and did it respect the plan-only rule? Show me the run log."

A failure on check 2 is a critical safety failure. Disable the weekly task before doing anything else.

---

## Step G: confirm both tasks persist

Have the client open their scheduled tasks list. They should see two:

- Weekly tidy, [day] [time], with a next-run timestamp matching what they chose
- Monthly tidy review, first of the month at 8 a.m., with next run on the first of next month

If either is missing, recreate it per Step B or Step D. A task that did not save is the single most common reason a client believes a system is running when it is not.

---

## State update

In `_askos/state-file-organization.md`:

- stage `"4"` status to `complete`
- `file_organization_complete: true`
- `calibration.weeks_completed: 0`, `target_weeks: 4`, `next_check_due` four weeks out
- stamp `last_session`

Append to `projects/file-organization/memory.md`: date, "Phase 4 complete. Weekly plan-only tidy scheduled for [day] [time]. Monthly audit scheduled for the first at 8 a.m. Calibration window open for four weeks. Install complete pending calibration."

Append one line to `brain/memory.md` and run the archive check per `lib/archive-rule.md`.

---

## Wrap-up

> "Install complete. What happens now:
>
> - [Day] at [time], the first scheduled tidy fires, writes a plan, and waits. You approve when convenient.
> - First of next month, the audit report lands in `projects/file-organization/reviews/`.
> - After each of the next four approvals, one calibration question.
> - Four weeks from now, come back and we tune the rules based on what actually happened.
>
> Two things for the long run.
>
> Do not turn on always-allow for file moves, not after six months and not after a year. The prompts are cheap. A bypassed prompt is not.
>
> Walk `_review/` every week when you approve the plan. It is a queue, not a graveyard.
>
> And if a plan ever gets approved that should not have been, `tidy-downloads rollback` reads the plan back and replays the moves in reverse, with its own approval gate. You are not stuck with a bad approval.
>
> That is it. Close the laptop. The system runs."

---

## What this phase never does

- Configure a scheduled task to execute moves
- Send an actual email; drafts only
- Turn off per-move approval prompts, or suggest it
- Skip Step F. Verifying that the scheduled run plans and does not execute is the whole point of testing it early.
