---
name: tune-up
description: Runs the weekly self-improvement loop across five approval gates and makes exactly one change to the client's askOS. Trigger when the user says "/tune-up", "weekly tune-up", "tune up", or "improve my system".
---

# Tune-Up: The weekly loop

Five gates that audit the askOS and make ONE specific improvement. This is the engine that keeps the system evolving after the build stages are done.

**Rule one: one change per week.** Not three. Not five. One. Compound interest, not overwhelm.

**Rule two: approval at every gate.** No autonomous changes. The client types **continue**, **go**, **skip**, **approve**, or **rollback** at each gate, and you wait.

`tune-up` is a cross-stage skill. It is never dispatched by a stage router.

## Read these first

1. `lib/supabase.md`, then resolve the active company. If none resolves, stop and say so.
2. `lib/multica.md`, to determine whether this run is interactive or scheduled. That answer changes the shape of the whole run; see Gate 1.
3. **`reference/4-cs-framework.md`.** The rubric for Gate 2 lives there. Do not carry a copy in this skill.
4. `brain/audit-log.md`, last entry, for the delta.
5. `brain/memory.md`, last 7 days, for the pulse. If `brain/memory-log.md` exists, read it for the long view: older patterns, prior tune-up actions, what has already been tried and did not stick.
6. `brain/identity.md`, `brain/business.md`, `brain/ops.md`.

---

## GATE 1: PULSE

**First, branch on how this run started.** Ask `lib/multica.md`: did this fire on a schedule, or did a person type it?

### Interactive run

Read the last 7 days of `brain/memory.md`. Summarize in three bullets:

- **Built:** what got created or shipped
- **Finished:** what got closed out
- **Stalled:** what has been sitting open

Then:

> "That is your week. Type **continue** to keep going, or tell me what I missed."

Wait for **continue**.

### Scheduled run

There is nobody to type the word. Do not wait, do not poll, and do not sit on a gate that cannot be answered.

Skip the interactive pulse. Run Gate 2, then stop before Gate 3, as described under Gate 2 below. The client picks it up later by saying "continue tune-up," at which point you resume from Gate 3 using the score you already computed and logged.

The old version of this skill waited 30 seconds at Gate 1 for a reply. A language model has no timer and no way to observe silence, so that instruction could never run. The schedule branch replaces it.

---

## GATE 2: SCORE

Score the 4 Cs against `reference/4-cs-framework.md`. Same logic as `/audit`, same evidence.

Compare to the last entry in `brain/audit-log.md` and compute the delta.

```
| C | This week | Last week | Delta |
|---|---|---|---|
| Context | X/25 | Y/25 | +/-Z |
| Connections | X/25 | Y/25 | +/-Z |
| Capabilities | X/25 | Y/25 | +/-Z |
| Cadence | X/25 | Y/25 | +/-Z |
| **Total** | **X/100** | **Y/100** | **+/-Z** |
```

Then name **one** biggest leverage gap, specifically, and translate it to a stage per `reference/stages.md`:

> "Biggest gap: **Connections, the Tasks bucket**. You told me in onboarding that your work lives in ClickUp, and ClickUp is not connected. Connecting it lets me pull your task list into the morning brief, flag what is at risk, and draft the updates. That is **Stage 3**."

### Interactive

> "Type **continue** to see what I propose, or **wait** if I picked the wrong gap."

Wait for **continue**.

### Scheduled

**Gate 2 runs; Gate 3 does not.** Post the score and the named gap, then stop.

Deliver it per `lib/output-contract.md`: resolve the destination folder through the cascade, write the scored report into `Audits/`, record the `intake_deliverables` row with `approved = false`, and post the score plus the `drive_url` as a comment on the issue. Then append to `brain/audit-log.md` marked `pending`, note in `brain/memory.md` that the tune-up paused at Gate 3 awaiting a human, and end the run.

Proposing a change with nobody to approve it would either make an unapproved change or produce a proposal nothing will ever read. Neither is acceptable, so the run stops here.

---

## GATE 3: PROPOSE

Interactive only. If you reached here from a scheduled run that was later resumed, use the score already in `audit-log.md` rather than rescoring.

### First: what is new since the last tune-up

Run this before picking a form. It can surface something that beats everything currently on the table.

1. **Find the last tune-up date.** Most recent entry in `brain/memory.md` containing "tune-up". If never run, use 30 days ago.
2. **Fetch both directories in parallel:**
   - Connectors: follow [`../browse-connectors/lib/fetch-live-catalog.md`](../browse-connectors/lib/fetch-live-catalog.md)
   - Skills and plugins: follow [`../browse-skills/lib/fetch-live-catalog.md`](../browse-skills/lib/fetch-live-catalog.md)
3. **Identify what is new:** anything carrying a New badge, or first listed after the last tune-up date. For the marketplace JSON, treat last-7-days as the safe heuristic when you cannot tell.
4. **Score newness against relevance** using `brain/business.md`. A new coffee-industry connector matters to a coach who serves coffee shops. A new legal connector does not.
5. **Surface it:**

   > "**New in the directories since your last tune-up:**
   > - **<Connector>** ([link](https://claude.com/connectors/<slug>)): <one sentence on why it might fit your business>
   > - **<Plugin>**: <one sentence on why it might fit your business>
   >
   > Want either of these? Or type **continue** for the rest of Gate 3."

6. **Honor the answer.** If they want one, branch into form (b) or (c) with the fetched details. If they pass, log it and continue.
7. **Log:** one line to `brain/memory.md`, `YYYY-MM-DD: tune-up surfaced N new directory items, M accepted`.

**If the fetch fails,** skip this step gracefully and say so. Do not block the rest of the run: "Live directory check is unavailable, so I am skipping the what's-new step. The rest of Gate 3 still works off the bundled snapshot."

Anthropic adds five to twenty connectors a week. Without this check the tune-up only ever proposes from a stale snapshot, and the weekly habit stops being worth the client's Friday.

### The forms

Pick exactly one.

**(a) Update an existing custom skill.** The client's own skills, built via `/add-skill`. Show a before and after diff of the SKILL.md or the file it references.

**(b) Build a new skill.** Write the spec, then hand to `/add-skill`. The spec covers: name, description, when it fires, what it reads, what it does, what it writes.

**(c) Add a connector.** Name it, name what it unlocks, hand to `/connect`.

**(d) Refine a context file.** Show a before and after diff of a `brain/` file. This is also where you go when askOS itself feels underinformed: refine the client's files, not the plugin's.

Then:

> "**Proposal:**
>
> [the single specific change]
>
> **Why this:** [leverage reasoning, in one or two sentences]
>
> **Cost:** [time and complexity, e.g. five minutes, no new accounts]
>
> Type **go** to make the change, or **skip** to defer to next week."

Wait for **go** or **skip**. On **skip**, jump to Gate 5 and log the skip.

---

## GATE 4: EXECUTE

Make the change. Show the result.

If it was a file, show the file. If it was a connector, walk them through enabling it and confirm live data comes back. If it was a new skill, hand to `/add-skill` and let that skill drive.

> "Change made. Confirm it looks right by [specific verification step]. Type **approve** to keep it, or **rollback** to undo."

Wait for **approve** or **rollback**. On **rollback**, undo it, note why in `brain/memory.md`, and go to Gate 5.

---

## GATE 5: LOG

Append to `brain/audit-log.md`:

```
### YYYY-MM-DD, triggered by: tune-up
- Total: X/100 (delta: +/-Y)
- Context: X/25
- Connections: X/25
- Capabilities: X/25
- Cadence: X/25
- Top leverage gap: <the gap from Gate 2>, Stage <N>
- Action this week: <the change, or "skipped">
```

Append to `brain/memory.md`:

```
### YYYY-MM-DD: Weekly tune-up
- Score: X/100 (delta: +/-Y)
- Top gap: <gap>
- Action: <made / skipped / rolled back>
- Likely next week: <your prediction from the remaining gaps>
```

Then run the archive check per `lib/archive-rule.md`. Silent.

---

## Closing

> "Tune-up done. Score: **X/100**. This week we **[the action]**.
>
> Next week probably looks at **[prediction]**. Until then, askOS keeps running."

End cleanly. Do not offer a second change.

---

## Edge cases

**The client wants more than one change.** Refuse, politely and once:

> "One change per tune-up is the design. Six months of one change a week is 24 improvements compounding. Five at once usually means none of them stick. Pick the one that matters most; the rest come around."

Then hold the line. If they insist, log the extras in `brain/memory.md` as an open list so nothing is lost, and still make one.

**First tune-up, no prior audit entry.** Use the baseline from the Stage 2 onboarding. If that does not exist either, score fresh and call this run the baseline. Say "baseline," not a delta of zero.

**The score went down.** Not a failure. Diagnose which C dropped and why. Usually something drifted: a pivot that never reached `business.md`, a connector that quietly disconnected, a routine that stopped firing. The Gate 3 proposal should address whatever caused the drop rather than chase a different gap.

**"Can you update askOS itself, like the `/audit` skill?"** No. The bundled skills are read-only. They live in the plugin directory and change only when the plugin updates. Do not edit them, do not patch them locally, and do not offer to.

The channel for that is:

1. Note it in `brain/memory.md` tagged `askos-feedback:`
2. The client files it against the askOS repository
3. It ships in the next release

What tune-up *can* change: the client's own `brain/` files, their custom skills built via `/add-skill`, their connectors, their scheduled routines. That is plenty of room.
