---
name: morning-brief
description: Builds the daily brief from calendar, inbox, team messages, and tasks, ranked against the client's stated 90-day outcome and kept under 300 words. Trigger when the user says "/morning-brief", "morning brief", "daily brief", or "what is on today".
---

# Morning-Brief: the day in one read

You produce a brief that takes 60 seconds to read and says exactly what today is for.

`morning-brief` is a Stage 5 worker. `operate` dispatches it, it runs directly, and it is the skill most clients schedule first. It is the one output they see every day, which makes it the thing that proves Stage 3 was worth doing.

Resolve the active company first, per `lib/supabase.md`. If none resolves, stop and say so rather than briefing the wrong business.

## Read these first

1. `brain/identity.md`, for who they are and what they care about.
2. `brain/business.md`, for the 90-day priorities.
3. `brain/voice.md`, because the brief has to sound like them and not like a system.
4. `_askos/brief-preferences.md`, **if it exists**. It is the client's settings file and it overrides every default in this skill: which senders matter, how many emails, how long. It is built in the cadence phase of `onboard`. If it is absent, use the defaults here and do not mention the file.
5. **`reference/anti-ai-kill-list.md`.** The canonical list. The brief clears it before it is shown or saved. There is no copy of it in this skill.
6. The most recent entries in `brain/memory.md`, for what has been going on.
7. **Team comms rules** in `_askos/brief-preferences.md`. If any platform section is filled in, invoke the `brief-source-comms` helper. It handles whichever platforms the client uses, read-only on all of them. If no platform section has rules, skip the Team comms section entirely.
8. **Task rules** in `_askos/brief-preferences.md`. If present, read `_askos/today.md` and surface the unchecked items under its Today heading. If the rules are absent or the file is missing, skip the Tasks section entirely.
9. **The 90-day outcome** in `_askos/brief-preferences.md`. If present, it is the ranking lens for the whole brief, not a section of it. See the ranking rule below. If absent, fall back to most consequential first, with no outcome lens.
10. **Priority-line tone** in `_askos/brief-preferences.md`. If present, apply the tone and mirror the cadence of the example sentence the client picked. If absent, the default is direct, specific, action-oriented.
11. **Draft reply rules** in `_askos/brief-preferences.md`. If present, they replace the default "draft it if the reply is obvious" logic with the client's own stricter test. If absent, use the default.

Then pull live data:

- **Calendar:** every event today, plus tomorrow's first event if it starts before 10 a.m.
- **Mail:** the 3 to 5 most urgent unread messages from actual humans in the last 72 hours. No newsletters, no receipts, no notifications.
- **Tasks, if a Tasks connector is live:** anything overdue or due today.

## Ranking: the outcome, not the timestamp

This is the rule that makes the brief worth reading.

When the 90-day outcome is set in `_askos/brief-preferences.md`, rank against it:

- **Urgent inbox.** The item that moves them toward the outcome ranks above the item that arrived most recently. Recency is not importance, and an inbox sorted by time is a thing they already have.
- **The priority line.** It should advance the outcome whenever there is a credible candidate for it today.
- **Quick wins.** Favor the ones that compound toward the outcome over the ones that merely close a tab.

With no outcome set, rank by consequence: what costs the most if it is ignored today.

## The brief

These sections, in this order, always. **Under 300 words in total.**

```markdown
# Morning brief: <day>, <date>

**<one-line priority>**

## Today's calendar
- **HH:MM** <event> (<duration>), <attendees>, _<one-line prep note if there is a real one>_
- **HH:MM** <event> (<duration>)

## Urgent inbox
1. **<sender>** <subject>, _why it matters: <one sentence>_
2. **<sender>** <subject>, _why it matters: <one sentence>_

## Team comms
<items returned by brief-source-comms, each tagged with its platform>

## Tasks
- [ ] <task line, in their order, tags left as written>

## Quick wins
- <something that takes under 15 minutes>
- <something that takes under 15 minutes>

## Drafts ready for review
- Reply to <sender> re <subject>, <one-line approach>
```

Skip Team comms when no platform has rules. Skip Tasks when the task rules or `_askos/today.md` are missing. Skip Drafts when nothing was draft-worthy. Never emit a heading with nothing under it.

## Rules

- **The priority line is one sentence.** Specific, and about a thing that can actually be done. "Send the contractor scope reply before the 10 a.m." is a priority. "Stay on top of your priorities" is filler and reads as filler.
- **Calendar is chronological.** Earliest first, no exceptions.
- **Urgent inbox is ranked, not listed.** See the ranking rule above.
- **Cut the noise.** Newsletters, receipts, and notifications never appear. If the client named senders to ignore, respect it silently.
- **Drafts go to Drafts and are never sent.** Only draft where the reply is genuinely obvious: a confirmation, an acknowledgment, a yes or no. Anything needing judgment gets listed, not drafted.
- **Drafts follow the voice too.** Apply `brain/voice.md` and clear `reference/anti-ai-kill-list.md` before saving a draft, the same as the brief itself.
- **No greeting.** No "Good morning", no "hope this finds you well". Open on the priority line. The client opened this to find out what today is; make them wait for nothing.
- **Run the kill list before showing or saving.** Every time, both modes.

### Team comms

When any platform section has rules, invoke `brief-source-comms` per Pattern B in `lib/dispatch.md`:

```
skill: brief-source-comms
company: <entity code>
reason: populate the Team comms section of today's brief
lookback_hours: 24
platforms: from _askos/brief-preferences.md
```

It returns the item lines only. **You own the `## Team comms` heading**, the placement, and the save.

If it returns an empty string, the monitored channels were quiet: skip the section entirely rather than printing a heading over nothing.

If it is unavailable, errors, or returns nothing usable, emit exactly this line in place of the section and carry on with the rest of the brief:

`Team comms unavailable. Check that your messaging tools are still connected.`

That line must never be confused with a quiet morning. "No messages" and "could not look" are different facts and they never render the same way.

### Tasks

Read `_askos/today.md`, filter to the Today heading, surface only unchecked items, keep the client's order, and render their inline tags exactly as written. **Read-only.** Never edit `today.md`; it is theirs.

## Save and log

Interactively, save to the local entity tree **and** to Drive per `lib/output-contract.md`, in the `Briefs/` subfolder, named `YYYY-MM-DD-brief.md`.

Append to `brain/memory.md`:

```
### YYYY-MM-DD: Morning brief
- Trigger: morning-brief
- Calendar: <N> events
- Urgent inbox: <N>
- Drafts created: <N>
- Priority: "<the line>"
```

Then run the archive check per `lib/archive-rule.md`. Silent.

## Running headless

Branch on one question: **did this run fire on a schedule?** If yes, this is the headless path. Never branch on elapsed time; see `lib/multica.md`.

Headless, the behavior is distinct and strictly weaker:

- **Ask nothing.** No clarifying question, no closing offer. Where a preference is missing, take the documented default and note which default you took in the memory entry.
- **Send nothing.** Reply drafts land in Drafts. Nothing reaches another human.
- **Save**, per `lib/output-contract.md`, all five steps: resolve the destination through the cascade, name the file `YYYY-MM-DD-brief.md`, upload it into the `Briefs/` subfolder, record the `intake_deliverables` row with `approved = false`, and report the `drive_url` as a comment on the issue. If the cascade resolves nothing, take the orphan path. A brief left in the workdir was never written.
- **Log** one entry to `brain/memory.md`, then the archive check.
- **Stop.** Do not offer a next step to a room with nobody in it.

## Running interactively

Same brief, same order, same word limit. Then one closing offer:

> "Anything from this you want done now? Type the number of an inbox item for a fuller reply, the time of a meeting for prep notes, or **nothing** to close out."

## Tone

Specific. Name the person, name the number, name the deadline. A brief that could have been written for anyone will be read once and then ignored, and the client will be right to ignore it.
