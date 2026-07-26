# Phase 0: Welcome

**Goal:** Set expectations, offer the sample first, verify the prerequisites, scaffold what Phase 1 will need, and create the state file.

**Time:** about 5 minutes here, then 25 for Phase 1.

---

## What to say

On the first run of `/onboard-daily-brief`:

> "Your morning brief already works: calendar, inbox, quick wins, drafts. We are going to extend it, not rebuild it.
>
> Seven phases, about two hours total. By the end your brief also pulls team comms from whichever platforms you use, reads a task file you maintain, and ranks everything against the one outcome you are chasing this quarter. Drafts get sharper too.
>
> Pause-friendly. Every phase ends at a clean break.
>
> One rule stays in force the whole way: **Claude drafts. You approve. You send.** This installer never sends an email, never posts to a messaging platform, and never touches your calendar.
>
> Before Phase 1, do you want to see a filled-in example of the five sections we are about to write? Reading one first makes the questions land faster. Type **sample**, or **go** to jump in."

## On **sample**

Read `samples/daily-brief-prefs-additions.md` if it is present in the install and display it in full. If it is not present, say so in one line and move on rather than improvising a fake example.

Then:

> "That is the block we will append to your existing `brief-preferences.md` in Phase 1. We are not rewriting your file, only adding to the bottom of it. Type **go** when ready."

## On **go**

Run the sequence below in order. Confirm each step before moving to the next.

---

## Step 1: verify the askOS install is complete

Read `_askos/state.md`. Confirm `install_complete: true`.

If it is false, stop and name what is open:

> "The askOS install is not finished. This installer needs your `brain/` files, your voice rules, your connectors, and an existing `brief-preferences.md`. Stages still open: [list from `_askos/state.md`]. Run `/operate` to see where you are."

Do not proceed on a partial install. Every phase after this one reads something that an unfinished stage was supposed to create.

## Step 2: verify `brief-preferences.md`

Confirm `projects/daily-brief/brief-preferences.md` exists.

**That file is built by the Cadence phase of `onboard`.** Name the phase, never a number. If it is missing:

> "`projects/daily-brief/brief-preferences.md` is missing. The **Cadence** phase of `onboard` builds it. Run `/onboard`, finish the Cadence phase, then come back here."

If it exists, read it and confirm these sections have real content rather than placeholders:

- When the brief fires
- Inbox rules: always matter, never matter, maximum count
- Calendar rules
- Priority line
- Draft replies
- Format preferences
- What to archive

If they are still placeholder text, walk the client back to the Cadence phase. Appending five sharp new sections onto seven vague old ones produces a brief that is confidently wrong.

## Step 3: verify the helper is installed

Confirm `skills/brief-source-comms/SKILL.md` exists in the plugin install. That helper is what Phase 3 activates.

If it is missing, the plugin install is partial. Tell the client to reinstall askOS and re-run this skill. Their workspace files, `brain/`, `projects/`, `outputs/`, and `_askos/`, survive a reinstall untouched.

Do not proceed without it. Phase 3 has nothing to activate.

## Step 4: verify the connectors

Ask rather than probing:

> "Three quick ones. Is your Gmail connector live? Your calendar connector? And which messaging platforms do you have connected, if any: Slack, Discord, Telegram, Teams, something else?"

Gmail or calendar not live means stop. Send them to the connector settings and have them re-run this skill.

Messaging platforms not live is fine at this stage. Write down which ones they named. Phase 3 walks through connecting them.

## Step 5: confirm sending is blocked

> "Open your Gmail connector permissions and confirm that sending email is blocked. Tell me when you have checked."

Wait for the confirmation. Do not proceed on an assumption.

This was set during the askOS install. You are re-confirming it here because this project makes drafts noticeably better, and the temptation to unblock sending grows in exact proportion to how good the drafts get. That is the moment the guardrail matters most.

## Step 6: scaffold

Create `projects/daily-brief/archive/` if it does not already exist. Everything else in `projects/daily-brief/` was created during the askOS install; leave it alone.

## Step 7: copy the calibration log into place

Copy this skill's `templates/memory.template.md` to `projects/daily-brief/memory.md`.

This is the project's own calibration log, and it is deliberately separate from `brain/memory.md`. `brain/memory.md` is the global session log that every skill appends to and that rotates per `lib/archive-rule.md`. `projects/daily-brief/memory.md` is the tuning log for this brief: the 7-day scoring table and the helper run entries. Both get written going forward and neither replaces the other.

Do not copy `today.template.md` yet. That happens in Phase 4, when the client is ready to fill it in.

Do not touch `brief-preferences.md`. Phase 1 appends to it.

## Step 8: create the state file

Copy `templates/state/state-daily-brief.template.md` from the plugin into the workspace as `_askos/state-daily-brief.md`. Set:

- `started` to the current ISO timestamp
- `last_session` to the same
- `active_company` to the entity code resolved in the parent skill's Step 1
- `next_phase: 1`
- stage `"0"` status to `complete`

---

## Verification

Do not advance until all of these are true:

- [ ] `install_complete: true` in `_askos/state.md`
- [ ] `projects/daily-brief/brief-preferences.md` exists with real content in all seven Cadence sections
- [ ] `skills/brief-source-comms/SKILL.md` exists in the plugin install
- [ ] Gmail connector live, sending blocked and confirmed by the client
- [ ] Calendar connector live
- [ ] `projects/daily-brief/archive/` exists
- [ ] `projects/daily-brief/memory.md` exists
- [ ] `_askos/state-daily-brief.md` exists, `next_phase: 1`, `active_company` matching `_askos/state.md`

---

## Transition

> "Baseline verified. Phase 1 appends five new sections to your existing preferences file: team comms, tasks, your 90-day outcome, priority line tone, and stricter draft rules. About 25 minutes, and it is the phase that decides how good everything downstream is. Do not rush it.
>
> Type **continue** when ready."

On **continue**, load `phases/01-extend-prefs.md`.
