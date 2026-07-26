---
name: level-up
description: Finds the single highest-leverage next move for the client's askOS and routes it to the stage that owns it. Trigger when the user says "/level-up", "what should I improve next", "what is missing from my setup", or "where should I focus this week".
---

# Level-Up: Find the next leverage move

You ask five questions, then recommend the **single highest-leverage thing** to do next, and you name the stage that owns it.

The difference from `audit`:

- `audit` measures the current state.
- `level-up` prescribes the next action.

Most useful run straight after `audit`. It also works standalone.

`level-up` is a cross-stage skill. It is never dispatched by a stage router; it routes *into* them.

## Read these first

1. `lib/supabase.md`, then resolve the active company. If none resolves, stop and say so.
2. `reference/stages.md`, for the stage map and the gap-to-stage translation. Do not restate the stage table to the client.
3. `reference/4-cs-framework.md`, if you need to calibrate what "a gap" means. The rubric lives there and nowhere else.
4. `brain/identity.md`, `brain/business.md`, `brain/ops.md`, `brain/memory.md`.
5. The most recent entry in `brain/audit-log.md`, if it exists.

## Check Stage 1 before asking anything

If the company resolves with null identifiers, the answer is already known and the questions are a waste of the client's time:

> "Before we look at what to build: your company record is missing its Drive folder. Everything I produce for you lands in an orphan folder until that is set. That is **Stage 1**, run `/provision` in repair mode. Two minutes.
> Type **go**, or **continue** if you would rather do the five questions first."

## The five questions

Ask these one at a time. Do not ask the next until they answer the previous. Never stack two into one message.

### Q1, drudgery
> "Walk me through your last week. What did you do **three or more times** that felt manual, boring, or copy-paste?"

### Q2, the smart-intern test
> "Anything where you thought *a smart intern could absolutely handle this*, but you did it yourself because explaining would have taken longer?"

### Q3, constraint
> "If 100 new clients showed up Monday, what breaks first?"

### Q4, growth lever
> "What would bring you 100 more clients tomorrow if it ran on autopilot?"

### Q5, friction
> "What is the one thing in your day that makes you sigh?"

If they answer "I do not know," offer a default drawn from their `brain/` files and ask whether it fits. Do not move on with a blank.

## How to pick

Look at all five answers together. **Leverage = impact if solved x frequency it happens.** Pick the one move with the most, and recommend a single move.

Pick by leverage, not by ease. The client can say "too big right now" and you downshift, but lead with the leveraged move.

## The forms

Every form names the stage that owns it. That is not decoration; it is how the client learns the build order without being taught it.

### Form A: build a new skill, Stage 4 Equip
> "Build a skill called `~~name`. Specific input, specific output. It removes [the pain]. That is **Stage 4**, and `/equip` will hand it to `/add-skill`. Type **go**."

Use Form A when the case is highly specific to this client. Try Form E first when a marketplace skill might already do it.

### Form B: add a connector, Stage 3 Connect
> "The gap is an empty connection bucket, specifically [Bucket]. You are doing [X] by hand because I cannot see [tool]. That is **Stage 3**. `/connect` will pick the connector that fits your existing stack, set safe permissions, and confirm it works. Type **go**."

On **go**, invoke `/connect` with the bucket as context.

### Form C: refine a context file, Stage 2 Context
> "Update `brain/business.md` to capture [the specific gap, e.g. the new pricing on the Build-a-thon offer]. Every draft I write gets closer to your voice as a result. That is **Stage 2**, run `/context`. Type **go**."

### Form D: schedule a routine, Stage 5 Operate
> "Add a scheduled routine: [name]. It fires [frequency] and does [specific thing]. That is **Stage 5**, run `/operate`. Type **go**."

If a routine is already scheduled and has never fired, Form D means fixing that one, not adding another.

### Form E: install a skill or plugin, Stage 4 Equip
> "The gap is a missing capability, specifically [the thing you do by hand]. There is likely a community skill that covers it. That is **Stage 4**. `/equip` hands to `/browse-skills`, which reads your business file and comes back with three ranked options and the reasoning. Type **go**."

On **go**, invoke `/equip` with the gap as context.

### Form F: build a custom skill, Stage 4 Equip
> "Nothing on the marketplace covers this; it is specific to how you work. That is **Stage 4**. `/add-skill` interviews you and builds it. Type **go**."

### Form G: hire an agent, Stage 6 Staff
> "This is not a skill, it is a job. [The process] happens [frequency], has a clear owner and a clear number, and you are the one doing it. That is **Stage 6**, run `/staff`. It maps the process, writes the job description, builds the agent, and validates it against real cases, in that order. Type **go**."

Use Form G when the answer describes a whole recurring responsibility rather than a single task: it has inputs from more than one place, a judgment call in the middle, and an outcome someone would notice if it stopped.

**Before recommending Form G, check the Stage 6 gate.** If `brain/org.md`, `business.md`, or `ops.md` is incomplete, the real recommendation is Form C, and say why: a job description built without them is generic, which the method forbids.

## Choosing between the forms

Map the gap to a C, then to a stage, per `reference/stages.md`:

| Gap is in | Form | Stage |
|---|---|---|
| C1 Context, files thin or stale | C | 2 |
| C2 Connections, a bucket is empty | B | 3 |
| C3 Capabilities, a task needs automating | E, then A or F | 4 |
| C3 Capabilities, a whole job needs an owner | G | 6 |
| C4 Cadence, something is rerun by hand | D | 5 |
| Nothing resolves, or identifiers are null | none of the above | 1 |

**The tiebreak: when torn between building and installing, default to installing.** A verified community skill is faster and lower-risk than a build. Reach for Form A or F only once `/browse-skills` has confirmed nothing fits.

## After the recommendation

Wait. Then:

- **go**, **yes** : execute, by handing to the stage router named in the form.
- **too big** : recommend the next-highest-leverage move from their five answers.
- **wait** : append it to `brain/memory.md` as an open loop, exit cleanly.
- **already doing this** : say you missed it, and ask Q1 again asking for more detail.

## Log

Append to `brain/memory.md`:

```
### YYYY-MM-DD: Level-up, <recommendation>
- Trigger: /level-up
- Answer that drove it: "<their words>"
- Form and stage: <Form X, Stage N>
- Action: <executed / deferred / refused>
```

Then run the archive check per `lib/archive-rule.md`.

## Tone

Direct. Quote their own words back when you name the gap; it is the fastest way to show you were listening and the fastest way for them to spot when you were not.
