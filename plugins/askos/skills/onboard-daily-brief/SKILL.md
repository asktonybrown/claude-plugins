---
name: onboard-daily-brief
description: "Project installer: expands the morning brief with team comms, a task file, a ranking lens, and tighter draft rules. Trigger when the user says \"/onboard-daily-brief\", \"set up my daily brief\", \"expand my brief\", or \"add Slack to my brief\"."
---

# onboard-daily-brief

A seven-phase installer that expands a working morning brief. The client already has `morning-brief` firing on calendar and inbox. This does not rebuild it. It adds:

- A **Team comms** section across whichever messaging platforms the client actually uses, via the `brief-source-comms` helper
- A **Tasks** section read from a markdown file the client owns, with no third-party task connector
- A **90-day outcome** that becomes the brief's ranking lens
- **Stricter draft selection rules**, replacing the fuzzy "if the reply is obvious" heuristic
- A **7-day calibration loop** that tunes all of it

Interactive only, per `lib/multica.md`. This skill asks questions and gates on typed words. It must never be scheduled.

## The rule that governs everything

> **Claude drafts. You approve. You send.**

State it in Phase 0 and repeat it in Phase 5. It is not a slogan, it is the permission model.

This skill never sends an email. Never posts to Slack, Discord, Telegram, Teams, or anything else. Never creates or edits a calendar event. Never modifies a task. It is read-only on every source it touches: Gmail, Calendar, and every messaging platform. It is write-only to `outputs/daily-brief/`, `projects/daily-brief/`, and Gmail Drafts.

If the client asks to bypass this, refuse, and say which part of the model they are asking you to remove.

---

## How to run

### Step 1: resolve the company

Per `lib/supabase.md`. Read `active_company` in `_askos/state.md`. If it does not resolve, stop and say so; do not guess.

### Step 2: read the project state file

Read `_askos/state-daily-brief.md`. Three cases:

| State | Do this |
|---|---|
| Missing | Fresh start. Copy `templates/state/state-daily-brief.template.md` into `_askos/state-daily-brief.md`, set `started`, set `active_company`, run Phase 0. |
| Exists, `next_phase: <N>` | Resuming. Load `phases/0N-*.md` and run it. |
| Exists, `daily_brief_complete: true` | Finished. Confirm, then offer the calibration check or `tune-up`. |

Check that `active_company` in this file matches `active_company` in `_askos/state.md`. A mismatch means two workspaces got crossed: stop and ask.

Field names and status values come from the template. `next_phase`, not `current_phase`. Status is one of `pending`, `in_progress`, `complete`, `skipped`.

### Step 3: check the prerequisites

Three checks, all before Phase 0 does anything.

**1. The askOS install is complete.** Read `_askos/state.md` and confirm `install_complete: true`. That flag flips only when all six stages in `reference/stages.md` are complete. If it is false, stop and name the stages still pending:

> "The askOS install is not finished yet. This installer builds on top of it. Stages still open: [list]. Run `/operate` to see where you are, or `/level-up` for the next move."

**2. `brief-preferences.md` exists and has real content.** Confirm `projects/daily-brief/brief-preferences.md` is present. **The file is built by the Cadence phase of `onboard`.** Cite that phase by name, never by number: the numbering has shifted between versions and a wrong number sends the client to the wrong place. If the file is missing:

> "`projects/daily-brief/brief-preferences.md` is missing. The **Cadence** phase of `onboard` builds it. Run `/onboard`, complete the Cadence phase, and come back."

If it exists but is still mostly placeholders, that is the same problem wearing a disguise. Send them back to the Cadence phase rather than appending sharp new sections on top of vague old ones.

**3. The helper is installed.** Confirm `skills/brief-source-comms/SKILL.md` exists in the plugin install. That file is what Phase 3 activates. If it is missing, the plugin install is partial: reinstall askOS, then re-run this skill. Workspace files, `brain/`, `projects/`, `outputs/`, and `_askos/`, survive a reinstall.

### Step 4: run the phase script

Each `phases/0N-*.md` is the source of truth for its phase. Follow it exactly. Do not improvise, do not skip questions, do not advance until the phase's own verification passes.

### Step 5: sample first, if they want it

At Phase 1, offer the worked example before the questions. Reading a filled-in version first makes the questions land faster for most people.

### Step 6: pause and resume

On **pause**, save state and say:

> "Phase [N] complete. You are [%] through. Resume any time with `/onboard-daily-brief`."

On **continue**, or on the skill being invoked again, read state and jump to `next_phase`.

### Step 7: close each phase

After a phase's verification passes:

1. Set that stage's `status: complete` and set `next_phase` to the following phase.
2. Stamp `last_session`.
3. Append a dated line to `projects/daily-brief/memory.md`.
4. Tell the client: phase complete, percentage through, one sentence on what is next, and "type **continue** when ready."

### Step 8: finish

After Phase 6 verification passes, set `daily_brief_complete: true`, run the integrated test described in Phase 6, and confirm:

> "Daily brief install complete. The brief fires tomorrow at [time]. Run `/tune-up daily-brief` after seven days of scoring."

Then append one line to `brain/memory.md` and run the archive check per `lib/archive-rule.md`.

---

## The design property that makes this safe

**The client never edits `morning-brief/SKILL.md`. Not once, in any phase.**

Every phase activates a conditional block inside the existing brief purely by appending a section to `projects/daily-brief/brief-preferences.md`. The brief reads its preferences file every time it fires and renders the sections it finds rules for:

```
1. Read brief-preferences.md
2. Pull calendar
3. Pull inbox
4. IF Q4 team comms rules exist for any platform
     invoke brief-source-comms, append the section
5. IF Q5 tasks rules exist AND projects/daily-brief/today.md exists
     read today.md, surface unchecked items under Today
6. Quick wins
7. Drafts, refined by Q8 if present
8. Save the brief, log to brain/memory.md
```

This matters for three reasons. A client who edits a skill file loses those edits on the next plugin update. A client who edits a skill file cannot be supported, because their brief is no longer the brief anyone else has. And a preferences file is something a non-technical person will actually maintain, which a skill file is not.

So: additive, never destructive. Phase 1 appends below a divider and leaves everything above it untouched.

---

## Phase map

| Phase | Title | What it activates | Time | Percent at completion |
|---|---|---|---|---|
| 0 | Welcome | Prerequisite checks and scaffolding | 5 min | 0 |
| 1 | Extend preferences | Nothing yet, configures Q4 to Q8 | 25 min | 17 |
| 2 | Verify baseline | Confirms the existing brief still renders clean | 15 min | 33 |
| 3 | Add comms sources | `brief-source-comms` | 15 min | 50 |
| 4 | Add task sources | The Tasks section | 15 min | 67 |
| 5 | Tighten drafts | Q8 draft selection | 15 min | 83 |
| 6 | Schedule and calibrate | The scheduled task and the 7-day loop | 25 min | 100 |

About two hours of work, spread over as many sittings as the client wants. Every phase ends at a clean break.

---

## The 7-day calibration loop

Phase 6 sets it up and it runs for seven weekdays after the install finishes. It is the part most clients want to skip and the part that decides whether the brief survives month two.

Each morning the client reads the brief and writes one line in `projects/daily-brief/memory.md` scoring it:

| Score | Means |
|---|---|
| **HIT** | The brief surfaced exactly what mattered. Nothing important missed, no noise. |
| **MISS** | Something mattered and the brief did not surface it. The client had to go dig it out. |
| **EXTRA** | The brief surfaced noise the client scanned past. |

Sixty seconds a day. On day eight, `tune-up daily-brief` reads the seven entries, finds the patterns, and proposes specific edits to `brief-preferences.md`, one at a time, each gated on approval.

A brief that is never scored drifts, because the business changes and the filters do not. Say that out loud in Phase 6 rather than presenting the loop as optional homework.

---

## Voice

- Direct. Short sentences. No corporate filler.
- Specific beats generic. Numbers beat adjectives.
- Push rather than hedge. "That is too vague, give me the channel names" is more useful than "you might want to consider being more specific."
- The canonical anti-AI kill list lives in `reference/anti-ai-kill-list.md`. Link it; do not restate it.
- Strong and weak examples live in the phase scripts. Use them the moment an answer goes soft.

---

## When the client gets stuck

Four steps, escalating. Work them in order and do not jump to step 4 because it is faster.

1. **Ask which question they are stuck on.** Often it is one of five, not all five, and naming it unblocks them.
2. **Use the Stuck prompt from the matching phase script.** Every question has one. They are written to convert an abstract question into a concrete lookup the client can actually perform.
3. **Show the worked example.** Read the matching section of `samples/daily-brief-prefs-additions.md` if that file is present in the install. If it is not, go straight to step 4.
4. **Draft a starter from `brain/business.md`.** Write a first version in their voice, show it, and say plainly that it is a starting point to edit rather than an answer. They correct faster than they compose.

**Never let a vague answer pass.** The brief is only as sharp as its preferences, and a soft answer here becomes a noisy brief every morning for a year. Being briefly annoying at question four is cheaper than that.

---

## Dispatch

Per `lib/dispatch.md`:

- This skill is reached from `operate` by Pattern A, gated handoff. It arrives with a company already resolved and a typed word already given. **Do not re-ask the gate.** Opening with "ready to begin?" makes the gate worthless.
- It calls no helpers itself. `brief-source-comms` is invoked by `morning-brief`, not by this installer. This skill only verifies the helper is present and writes the preferences that cause the brief to call it.
- If the client actually wants a one-off brief right now rather than a two-hour install, that is Pattern C: name `morning-brief`, offer **brief** or **install**, and redirect at most once.

## What this skill never does

- Send an email, post a message, create a calendar event, or modify a task
- Edit `morning-brief/SKILL.md` or any other skill file
- Rewrite or reorder the existing sections of `brief-preferences.md`
- Write to `projects/daily-brief/today.md`. The client owns that file.
- Run on a schedule
- Accept a vague answer to move a phase along
