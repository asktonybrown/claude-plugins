# Verify

**What this phase does:** Runs one end-to-end test that exercises everything built so far, produces the baseline score, and marks the core install finished. Then it offers the two optional phases that unlock the Workforce module.

**Time:** 20 minutes.

**Output:** `brain/audit-log.md` with the baseline entry, a deliverable in `outputs/`, and `onboard.install_complete: true`.

**Reads:** every `brain/` file that exists, `reference/4-cs-framework.md`, `reference/stages.md`.

**This is a real finishing line.** A client who stops here has a complete, working operating system. The two phases after it are optional and both endings are valid completions. Do not treat stopping here as quitting.

---

## Step 1: Greet and gate

Say:

> "Verify. One test that exercises everything at once: what Claude knows about you, what it can reach, whether it sounds like you, and whether the schedule works. Then your baseline score. About twenty minutes.
>
> Type **go**."

Wait for **go**.

## Step 2: The end-to-end test

Six steps. Show the result of each before starting the next, and if one fails, name the phase to revisit by name rather than by number.

**2a. Context.** Read the `brain/` files that exist and summarize in three sentences, in the client's own words: who they are, what they sell, how they write. Ask: "Does that sound like you? Type **yes** or **no**." A no means the files are thin or in the wrong place; point at the Identity and Business phases.

**2b. Built-ins.** Ask them to confirm Skill Creator, docx, pptx, and canvas design are still switched on. Do not continue until they are; if Skill Creator is off, `/add-skill` does not work and one of the tune-up options is dead.

**2c. Live data.** Pull real data from both connections: every calendar event for the next seven days, and the three most urgent unread emails from actual humans in the last three days. A failure here points at the Connectors phase.

**2d. Judgement.** Pick the single most consequential thing in that week and say why in two sentences. Ask whether they agree. This tests whether `brain/business.md` holds real priorities or generic ones.

**2e. Voice.** Draft three short posts about that item using `brain/voice.md`, three to five sentences each, clearing `reference/anti-ai-kill-list.md`. Ask: "Does this sound like you?" A no means the voice file needs more samples; log it as an open loop and point at the Voice phase.

**2f. Filing.** Save the drafts to `outputs/ai-os-verification/YYYY-MM-DD-drafts.md`, and to Drive per `lib/output-contract.md`. Confirm the full path out loud. If the Drive write takes the orphan path, say so: that means the company record is missing its folder, which is a `/provision` repair.

Then report honestly which of the six worked and which did not, naming the phase to revisit for each failure. Do not smooth over a failure to end the phase on a high note.

## Step 3: The baseline score

Invoke `/audit`. It reads `reference/4-cs-framework.md`, which is the only copy of the rubric; do not score by hand here and do not restate the bands.

Two things to expect on a first run, so neither reads as a problem:

- There is no prior entry, so the result is a baseline, not a delta.
- Cadence is capped at 8 if nothing is watching for missed scheduled runs, whatever the client answered in the Cadence phase. Say that plainly if it happens.

Save the result to `brain/audit-log.md`. If the file does not exist, create it with a title and let `/audit` own the entry format from there.

Report it in three lines, no more:

> "Baseline: **<X> out of 100**. Context <n>, Connections <n>, Capabilities <n>, Cadence <n>.
> The gap worth closing first is **<one specific thing>**, because <one clause about something they already do>.
> That is Stage <n>, `<router name>`, whenever you want it."

Name one gap, never a ranked list of four, and name the specific change rather than the letter. Translate it to a stage per `reference/stages.md`.

## Step 4: Mark the core install complete

In the `onboard:` block of `_askos/state.md`:

- `phases.verify.status: complete`
- `install_complete: true`
- `baseline_score: <X>`
- `next_phase: org`

Do not touch the top-level `install_complete`. That belongs to the six-stage map and flips only when all six stages are done.

## Step 5: Log

```
### YYYY-MM-DD - Core install complete, baseline scored

- **What we worked on:** Ran the end-to-end test across context, connections, voice, and filing. Produced the baseline score.
- **Files touched:** `outputs/ai-os-verification/`, `brain/audit-log.md`, `_askos/state.md`.
- **Decisions made:** Baseline <X>/100. Top gap: <specific thing>. Workforce phases: <continued or stopped here>.
- **Open loops:** <every failed test step and the phase that fixes it, or "none">
- **Next time do:** <Org phase, or "wait for tomorrow's brief">
```

Then run the archive check per `lib/archive-rule.md`.

## Step 6: The gate

Say this, and then wait. Do not start the next phase on enthusiasm.

> "Your operating system is live. Tomorrow morning the brief arrives on its own, and <day> the first tune-up fires.
>
> Two more phases exist. They unlock the Workforce module, which is where AI employees own outcomes rather than answering questions, and between them they cover about sixty-three more fields: your department structure and who owns what, then the deep customer profile and how your offer is built. Roughly an hour, and you can split it.
>
> Type **continue** to keep going, or **stop here** to finish with the operating system only.
>
> Both are real endings. Most people should stop here for a month, use the thing, and come back when the daily habit has stuck."

**On stop here:**

Set `workforce_unlocked: false` and `next_phase: org`, so the two phases stay available. Then close:

> "Done. Say **continue onboarding** whenever you want the last two phases, and `/audit` any time you want to re-score. Go and use it."

Do not offer anything else. Do not add a summary. Stop.

**On continue:**

> "Right. **Org** first: your departments, teams, and who owns what. About twenty minutes."

Run the Org phase.

## Step 7: If they come back later

When `install_complete` is true and `workforce_unlocked` is false, this skill re-offers the gate rather than re-running anything. Report the baseline score, say what the two phases cover, and wait for **continue**.
