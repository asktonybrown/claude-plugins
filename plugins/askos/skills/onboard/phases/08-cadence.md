# Cadence

**What this phase does:** Writes the settings file the morning brief reads on every run, then puts two things on a schedule: the brief every weekday, and the tune-up every week. This is the phase that turns a set of skills into a system that arrives on its own.

**Time:** 15 minutes.

**Output:** `projects/daily-brief/brief-preferences.md`, plus two scheduled tasks.

**Reads:** `brain/ops.md`, `brain/business.md`, `brain/skills-tour.md`, `lib/multica.md`.

---

## Step 1: Greet and gate

Say:

> "Cadence. Two routines. One runs every weekday morning and tells you what today looks like. The other runs once a week and improves one thing about this system. About fifteen minutes.
>
> Type **go**."

Wait for **go**.

## Step 2: Build the brief settings

The morning brief reads a settings file on every run. Without it, it guesses which emails matter, and it guesses badly.

Say:

> "Before we schedule anything, I need to know what a useful morning looks like for you. Eight questions, about five minutes."

Ask one at a time:

1. "What time should the brief land on a weekday?" Default 7 a.m.
2. "Weekends: run it, or skip?" Default skip.
3. "Who always matters? Name three to five people, addresses, or patterns. Current clients, replies to quotes, your accountant."
4. "Who never matters? Newsletters, receipts, no-reply addresses, whatever you delete without reading."
5. "How many emails should it surface each morning?" Default three to five.
6. "Any calendar events to leave out? Personal blocks, all-day placeholders."
7. "What should it never draft a reply to?" Pricing, contracts, apologies, anything emotional. This is the safety question, so press for a real answer.
8. "How long should the brief be?" Default 150 to 300 words.

Build the file with a section per answer, show it as a code block, iterate until they type **looks good**, and save to `projects/daily-brief/brief-preferences.md`. Create the folder if it does not exist.

Say: "Saved. The brief reads that every time it fires, so change it whenever your week changes."

## Step 3: Schedule the morning brief

Walk them through it:

> "Open the schedule panel and add a new task.
>
> Name: Morning brief.
> When: every weekday at <their time>.
> Folder: <workspace path>.
>
> Tell me when you are at the prompt field."

Wait, then give them the prompt to paste:

```
Run my morning brief. Read projects/daily-brief/brief-preferences.md for what matters
and brain/voice.md for how I write. Save it to outputs/daily-brief/YYYY-MM-DD-brief.md
and append one line to brain/memory.md.
```

Have them save it, then run it once with "run now" and confirm the file appears where it should. If the brief reads generic, `brain/voice.md` is not being found; check the path before moving on.

## Step 4: Schedule the weekly tune-up

Same shape:

> "Second one. Name: Weekly tune-up. When: <their day and time>, and Friday afternoon works best for most people. Same folder."

The prompt:

```
Run my weekly tune-up. Walk all five gates and wait for my approval at each one.
If I am not here when this fires, save the score to brain/audit-log.md, stop at the
first gate, and I will say "continue tune-up" when I am back.
```

Then walk the first gate with them live so they know what to expect. There is no week of history yet, so demonstrate the shape and stop; propose nothing.

## Step 5: Ask whether the machine sleeps

This is the question that decides whether any of the above actually happens, so ask it directly rather than burying it in a note.

> "One thing that catches people out. Scheduled tasks only fire while this machine is awake and the app is running. They do not run in the cloud.
>
> So: does your machine sleep overnight? Type **it sleeps** or **it stays on**."

Wait for the answer and act on it.

**It stays on.** Good. Confirm the app launches at startup. Say the brief will be waiting when they sit down.

**It sleeps.** Say the consequence plainly:

> "Then a 7 a.m. brief will not exist at 7 a.m. It will generate when you open the machine, which is usually fine, but it means the schedule is really 'first thing after I wake the laptop' rather than a fixed time. Two options: leave the machine on overnight, or move the brief to a time you are reliably at the desk."

Let them choose, and record whichever they picked.

Then say the second half, which matters more:

> "Scheduled tasks do not retry and do not tell you when they fail. A task that quietly stopped three weeks ago looks exactly like a task that is working. So check on Friday, when the tune-up fires, whether the briefs actually arrived that week."

Record the answer in `brain/ops.md` under the cadence line in Measurement standards, and in the memory entry. `/audit` reads it: per `reference/4-cs-framework.md`, Cadence is capped at 8 when nothing is watching for missed runs, however many tasks exist.

## Step 6: Record the recurring skills

Add both to the "Recurring skills" table in `brain/skills-tour.md`: name, schedule, the date of the test fire, and whether it is still firing. A recurring skill whose last fire is more than two intervals old is broken rather than idle, and that table is how anyone notices.

## Step 7: Log

```
### YYYY-MM-DD - Cadence set

- **What we worked on:** Wrote the brief settings file. Scheduled the morning brief and the weekly tune-up, and test-fired both.
- **Files touched:** `projects/daily-brief/brief-preferences.md`, `brain/skills-tour.md`, `brain/ops.md`, the schedule panel.
- **Decisions made:** Brief at <time>, weekdays <only or including weekends>. Tune-up <day and time>. Machine <sleeps or stays on>.
- **Open loops:** First real tune-up fires <day>. Confirm the briefs arrive that week.
- **Next time do:** Verify phase.
```

Then run the archive check per `lib/archive-rule.md`.

## Step 8: State update

- `phases.cadence.status: complete`
- `next_phase: verify`

## Step 9: Hand off

Say:

> "Cadence done. Tomorrow morning you get a brief without asking for one.
>
> Next is **Verify**, the last phase of the core install: one end-to-end test that exercises everything you have built, then your baseline score. About twenty minutes.
>
> Type **continue** to keep going, or **pause** to stop here."
