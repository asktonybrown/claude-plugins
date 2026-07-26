---
name: operate
description: "Stage 5 of askOS: Operate. Gets the system running on a schedule so the work happens without being asked. Trigger when the user says \"/operate\", \"set up my routines\", or \"what should run automatically\"."
---

# Stage 5: Operate

Stage 5 is the line between an AI operating system and a very good chat window. Everything before this runs when the client remembers to ask. Stage 5 is what runs when they do not.

This is a router. It reports what fires and dispatches. It never writes a brief or a schedule itself. See `lib/stage-router.md`.

## 1. Resolve the company

Read `lib/supabase.md` and resolve the active company. If none resolves, stop:

> "I do not know which company this is for. Run `/provision` first, or tell me the entity code."

## 2. Report position

Position is which routines are scheduled **and confirmed firing**. Those are two different facts and this router refuses to blur them.

For each routine, classify:

| Class | Test |
|---|---|
| **Firing** | Scheduled, and there is evidence of at least one run that produced output |
| **Configured** | Scheduled, and no evidence it has ever actually run |
| **Absent** | Not scheduled |

Evidence of firing means a dated entry in `brain/memory.md`, a deliverable in the folder the routine owns per `lib/output-contract.md`, or the client confirming they received it. A schedule existing in a settings pane is not evidence.

Say the distinction out loud. Configured is not firing:

> "Stage 5 of 6: Operate.
> Firing: none.
> Configured: morning brief, weekday 7 a.m. It has been scheduled 11 days and I can find no output from it.
> Absent: weekly tune-up, file cleanup.
> Configured is not firing. A schedule that has never produced anything is a schedule that is not working, and eleven days is long enough to call it."

### The sleep question

The single most common cause of Configured-but-not-firing is a machine that is asleep at the scheduled time. Ask it directly, in plain words, as the one question this router is allowed:

> "Does your computer sleep overnight, or is it always on?"

Wait for the answer before naming a next action. If it sleeps, the next action is the schedule time or the wake strategy, not another routine. There is no point adding a second thing that will not fire.

Do not ask this question when everything is already Firing. It is only earned by a gap.

## 3. Name one next action

One, chosen by leverage.

- **Fix a Configured routine before adding a new one.** The client has already agreed to it; it just does not work. That is the cheapest possible win and the highest trust return.
- The morning brief is the first routine worth having, because it is the one the client notices every day and the one that makes Stage 3 visible.
- The weekly tune-up is second, because it is the loop that improves everything else.
- Cleanup and voice routines come after both, since they are useful but not habit-forming.

Say why in one clause:

> "Next: move the morning brief to 9 a.m. Your machine is asleep at 7, which is the whole reason it has never fired."

If routines are firing reliably and the wake question is answered, say so and point at Stage 6, with the caveat from `reference/stages.md`: a client can stop here and have a complete working system, and many should for the first month.

## 4. Dispatch on a typed word

| Word | What happens |
|---|---|
| **go** | Invoke the worker for the named action |
| **skip** | Log the deferral and report the next action after it |

The workers this stage owns:

| Worker | What it gives the client |
|---|---|
| `morning-brief` | The daily brief itself |
| `onboard-daily-brief` | Expands the brief with team comms and task sources |
| `voice-writer` | Drafts in the client's voice, on demand or on a schedule |
| `tidy-downloads` | Plan-then-approve folder cleanup, moves only, never deletes |
| `onboard-file-organization` | Sets up that cleanup as a standing routine |

Name the word in bold and wait.

## 5. Log

Append one line to `brain/memory.md` recording what was dispatched or deferred, including the answer to the sleep question if it was asked, then run the archive check per `lib/archive-rule.md`.

The sleep answer belongs in memory because the next audit will score Cadence on it, and re-asking a question the client already answered is how a system loses credibility.

## Rules

- This router writes nothing but memory entries.
- Never report a schedule as working because it exists. Firing means it produced something.
- One question at a time. The sleep question is the one; do not stack a second onto it.
- Interactive only. The workers this stage dispatches can run headless; this router cannot. See `lib/multica.md`.
