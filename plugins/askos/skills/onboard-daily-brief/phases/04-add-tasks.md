# Phase 4: Add task sources

**Goal:** Create `projects/daily-brief/today.md`, have the client fill it with real tasks, and confirm the brief renders the tasks section per the Q5 rules.

**Time:** about 15 minutes.

**Why it exists:** A morning brief without the client's own tasks is half a brief. The brief reads `today.md`. The client owns `today.md`. Claude never writes to it.

---

## What to say

> "Phase 4 wires in your tasks. We are not integrating a project management tool. You keep a markdown file, the brief reads it, that is the whole design.
>
> Why a plain file? Because the only thing that reliably knows what matters today is you. Any system that scores and ranks your tasks for you will be wrong some mornings, and it will be wrong in a way you cannot see. A file you edited five minutes ago is the most accurate task list in the world."

---

## Step 1: create the file

Copy this skill's `templates/today.template.md` to `projects/daily-brief/today.md`.

Show it to the client:

```markdown
# Today: <day, date>

- [ ] <task>
- [ ] <task>
- [ ] <task>

---

# Parking lot: this week

- [ ] <task>

---

# Done
```

> "This file is yours. The brief reads only the Today section. The parking lot never surfaces. Done is for you. Inline tags the brief understands: `[QUICK WIN]`, `[OVERDUE]`, `[DELEGATE]`, `[BLOCKED]`."

---

## Step 2: have them fill it in

Three to five real tasks for today, replacing the placeholders. Fewer than three is fine if that is genuinely what is on their plate.

If they stall:

> "What did you say to yourself this morning when you sat down? Whatever those things were, that is the list. It does not have to be polished."

**Strong:**

```markdown
# Today: Tuesday May 5

- [ ] Review PR #47 [QUICK WIN]
- [ ] Send the Acme retainer proposal [OVERDUE]
- [ ] Record three onboarding videos for the new client
```

**Weak, do not accept:**

```markdown
- [ ] Work on stuff
- [ ] Catch up on things
- [ ] Be productive
```

There is nothing there for the brief to surface that helps anyone. Push for specifics; the difference takes 30 seconds and lasts a year.

---

## Step 3: confirm Q5 is sharp

Open `brief-preferences.md` at Q5 and confirm four things:

- The file path is `projects/daily-brief/today.md`
- The surface rule is: the Today section, unchecked items only, in the order written
- The tags are named: `[QUICK WIN]`, `[OVERDUE]`, `[DELEGATE]`, `[BLOCKED]`
- The update timing is stated: Sunday night, or each morning

If Q5 is thin, tighten it now with the Q5 Stuck prompt from Phase 1, before running the brief.

---

## Step 4: run the brief

Have the client run `morning-brief`. The tasks section should appear after team comms, or after urgent inbox if the comms section is empty:

```
## Tasks (today.md)
- [ ] Review PR #47 [QUICK WIN]
- [ ] Send the Acme retainer proposal [OVERDUE]
- [ ] Record three onboarding videos for the new client
```

---

## Step 5: diagnose

1. Are all the unchecked Today items showing?
2. Does the order match the file?
3. Are the tags rendering?
4. Is the parking lot staying out?
5. Are completed items staying out?

**Parking lot leaking in:** Q5 needs to say "only items under the Today header".

**Completed tasks showing:** Q5 needs to say "unchecked items only".

**Tags not rendering:** the tag in `today.md` is not spelled the way Q5 specifies. `[QUICK WIN]`, not `[Quick Win]` and not `[QUICKWIN]`.

---

## Step 6: set the update ritual

> "The file is yours to keep current. Two patterns work and neither is better than the other:
>
> Sunday night. Ten minutes, fill in Today and the parking lot for the whole week, then tweak each morning.
>
> Daily. Five minutes before the brief fires, fill in Today fresh and pull from the parking lot as needed.
>
> Pick one and put it in your calendar as a recurring block. The brief is exactly as good as this file is current."

If they have a preference, write it into Q5 so the brief and the next tune-up both know it.

---

## Verification

- [ ] `projects/daily-brief/today.md` exists with three or more real tasks
- [ ] Q5 is specific on path, surface rule, tags, and timing
- [ ] The brief carries a tasks section
- [ ] Only Today items, only unchecked, in the written order
- [ ] Tags render inline
- [ ] The client has committed to an update ritual and scheduled it

---

## State update

In `_askos/state-daily-brief.md`: stage `"4"` status to `complete`, `next_phase: 5`, stamp `last_session`.

Append to `projects/daily-brief/memory.md`: date, "Phase 4 complete. today.md created with [N] tasks. Update ritual: [Sunday night or daily]."

---

## Pause point

> "Phase 4 complete. You are 67 percent through. Two phases left. Phase 5 sharpens your draft rules, about 15 minutes. Type **continue** when ready, or **pause** to stop here."

On **continue**, load `phases/05-tighten-drafts.md`.
