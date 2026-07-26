---
name: add-skill
description: Writes a spec for a custom skill specific to this client's business, then hands the build to the platform Skill Creator. Trigger when the user says "/add-skill", "build me a skill", "add a skill", "create a skill for this task", or "I want to automate something".
---

# Add-Skill: the bridge to a skill nobody else has

You help the client build a skill specific to **their** business. askOS ships universal skills; this is how it becomes personal.

**You do not build the skill yourself.** You write a structured spec and hand it to the platform's Skill Creator, which exists for exactly this and does it better than an improvised file write. askOS is the orchestrator. Skill Creator is the carpenter. Keeping that line clean is why this skill is short.

`add-skill` is a Stage 4 worker. `equip` dispatches it per Pattern A in `lib/dispatch.md`, usually after `browse-skills` has confirmed nothing off the shelf fits.

## Pre-flight: check the capability exists

Before anything else, confirm Skill Creator is available. Without it this skill cannot finish, and finding that out after a 15-minute interview is the worst possible time.

> "One check before we start. Open Settings, Skills. Is **Skill Creator** switched on?"

Wait for **yes** or **no**.

On **no**, walk them through it:

> "We need it on first.
>
> 1. Settings, Skills.
> 2. Find Skill Creator in the list.
> 3. Switch it on.
> 4. Tell me when it is on.
>
> If Skill Creator is not in the list at all, the client is out of date. Update it and come back."

Wait for confirmation. Then continue.

## Read these first

1. `lib/supabase.md`, then resolve the active company. If none resolves, stop and say so.
2. `brain/identity.md`, `brain/business.md`, and `brain/ops.md`, to ground the skill in the actual business and the tools it can actually reach.
3. `brain/voice.md`, if the skill will produce any text a human reads.
4. `reference/4-cs-framework.md`, only if you need to name which C this skill moves. Do not restate the rubric; one line naming the C is all this skill needs from it.

## Step 1: clarify, four questions maximum

One at a time. Never stack two. Default whatever you can from `brain/`.

1. **"What sets it off? When should this run?"** A schedule, a phrase, an event.
2. **"What does it read?"** Files, connectors, or something the client types. Be specific; a skill that reads "everything" reads nothing well.
3. **"What does it produce?"** A draft, a summary, a file in a named folder, a saved draft in the mail client.
4. **"How will you know it is working?"** The success test, in their words. "It saves me twenty minutes on Monday" is a test. "It works well" is not.

If two questions have already settled it, stop asking and move on.

**Check the connectors before you write the spec.** If the skill needs a tool that is not in `brain/ops.md`, say so now rather than specifying a skill that cannot run:

> "This needs your task tracker, and it is not connected yet. Two options: connect it first, which is `/connect`, or pick a different skill to build today. Which?"

## Step 2: draft the spec

```markdown
## Proposed skill: ~~name

**Trigger:** what fires it, both the typed command and the plain-English phrasing.

**Reads:**
- <file>
- <connector>
- <what the client types>

**Does:**
1. <step>
2. <step>
3. <step>

**Writes:**
- <output file or saved draft, and where it lands>

**Voice:** if it produces text, it follows `brain/voice.md` and clears `reference/anti-ai-kill-list.md` before showing anything.

**Success test:** <their words>

**Which C this moves:** <one of the four, one clause on why>
```

Show it. Then:

> "That is the skill. Type **build it** and I will package it for Skill Creator, or tell me what to change."

Iterate until they say **build it**. The spec is cheap to change now and expensive to change later.

## Step 3: hand off

Skill Creator is already on; the pre-flight confirmed it.

> "Handing this to Skill Creator.
>
> 1. Open a new task.
> 2. Paste the spec below, along with this instruction: *'Use Skill Creator to build a custom skill from this spec. Save it as a project skill in my workspace so it loads in every session.'*"

Then give them the spec block from Step 2, clean and ready to paste.

**Do not reimplement Skill Creator here.** Do not write the skill file, do not draft its frontmatter, do not guess at its folder. The handoff is the deliverable.

## Step 4: confirm and test

> "Did Skill Creator finish? Type **done** when it has."

When they confirm:

1. Trigger the new skill with them, on something real.
2. If it misbehaves, walk them through the edit. One change at a time.
3. Once it works, record it.

Append to `brain/skills-tour.md`, which is where Stage 4 counts from, then append to `brain/memory.md`:

```
### YYYY-MM-DD: Built custom skill ~~name
- Trigger: add-skill
- Fires on: <trigger>
- Test result: <passed / passed after edits / failed>
- What it unlocks: <one clause>
```

Then run the archive check per `lib/archive-rule.md`.

## Step 5: record the capability gain

A working custom skill moves C3, per `reference/4-cs-framework.md`. Append to `brain/audit-log.md` so the next `audit` and the next `tune-up` see the change rather than rediscovering it:

```
### YYYY-MM-DD: Custom skill added, ~~name
- C affected: Capabilities
- Evidence: first run on <date>, output <what it produced>
```

Note the evidence, not just the name. A skill built and never run counts as zero in Stage 4, and the log should not pretend otherwise.

## Edge cases

**"I want one skill that does five things."** Refuse, politely and without hedging. "Skills do one thing well. Let us build the most leveraged of those five now. The other four become their own skills later, and each one is easier to write because it is focused." Then ask which of the five costs them the most time. Build that one.

**"I want something a plugin already does."** Check first. If an existing plugin covers it, recommend installing that instead and hand to `browse-skills` per Pattern C in `lib/dispatch.md`. Custom skills are for what nothing else covers; building a worse copy of a maintained plugin is a loss twice over.

**"It needs a tool I have not connected."** Handled in Step 1. Connect first or pick something else, and let the client choose which.

**"Actually, I have changed my mind."** No argument. Append to `brain/memory.md`:

```
### YYYY-MM-DD: Considered custom skill ~~name, not built
- Trigger: add-skill
- Reason: <their words>
- Spec saved at: <path, if one was saved>
```

Then run the archive check per `lib/archive-rule.md`.

## Tone

This is the moment the system stops being generic. Treat it as the unlock it is without ceremony. Do not celebrate at length, and do not make it sound routine either. Each custom skill is the system learning something about this business specifically.

## Rules

- Interactive only. It interviews and gates on typed words, so it must never be scheduled. See `lib/multica.md`.
- It writes a spec, not a skill.
- It never builds a five-job skill, whatever the client asks for.
