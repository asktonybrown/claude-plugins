---
name: equip
description: "Stage 4 of askOS: Equip. Gives Claude things it can do beyond conversation, measured by skills actually run rather than skills installed. Trigger when the user says \"/equip\", \"what skills should I add\", or \"Claude is slow\"."
---

# Stage 4: Equip

Stage 4 is about capability, and capability is measured in use. A skill sitting installed and untouched is worth exactly what an uninstalled skill is worth.

This is a router. It reports what has been run and dispatches. It never builds or installs a skill itself. See `lib/stage-router.md`.

## 1. Resolve the company

Read `lib/supabase.md` and resolve the active company. If none resolves, stop:

> "I do not know which company this is for. Run `/provision` first, or tell me the entity code."

## 2. Report position

Position comes from `brain/skills-tour.md`, cross-checked against `brain/memory.md`.

**Count skills that have been RUN, not skills that are installed.** This is the whole point of the stage. An installed skill counts as zero until there is evidence it produced something.

What counts as evidence:

- An entry in `brain/skills-tour.md` recording a run, with a date.
- A line in `brain/memory.md` describing output the skill produced.
- A deliverable row or a file in the folder the skill owns, per `lib/output-contract.md`.

What does not count: the skill appearing in a plugin list, the user saying they installed it, or a demo run during onboarding that produced nothing the client kept. Say so plainly when you have to.

Report the count and name them:

> "Stage 4 of 6: Equip.
> Run at least once: 3 askOS skills. `provision`, `onboard`, `morning-brief`.
> Installed but never run: `voice-writer`, `tidy-downloads`, `audit`.
> Custom skills built: 0.
> `voice-writer` is the expensive one on that list. It is the skill your voice file exists to feed."

If `brain/skills-tour.md` does not exist, say Stage 2 has not produced it yet and that the count is unverifiable rather than zero. Do not guess.

## 3. Name one next action

One, chosen by leverage. The ordering that usually holds:

- **Run something already installed** before installing anything new. Zero cost, and it converts a zero into a one.
- Then install, if there is a marketplace skill that fits the gap. Verified and fast.
- Then build, only when nothing installable fits the client's specific workflow.
- Jump the queue for `optimize` when the complaint is speed. A slow session makes every other skill feel worse, so it outranks a new capability.

Say why in one clause:

> "Next: run `voice-writer` on one real email. It is installed, your voice file is filled, and it is the fastest proof that Stage 2 was worth the hour."

If the client is running skills regularly and has at least one custom skill, say so and point at Stage 5, or at Stage 6 if Stage 5 is already firing.

## 4. Dispatch on a typed word

| Word | What happens |
|---|---|
| **go** | Invoke the worker for the named action |
| **skip** | Log the deferral and report the next action after it |

The three workers this stage owns:

| Worker | When |
|---|---|
| `browse-skills` | Install an existing skill or plugin that fits a named gap |
| `add-skill` | Build a custom skill when nothing installable fits |
| `optimize` | Diagnose and fix a slow session |

When in doubt between installing and building, dispatch `browse-skills` first. It will confirm whether anything fits before `add-skill` spends an interview.

Name the word in bold and wait. One question at a time.

## 5. Log

Append one line to `brain/memory.md` recording what was dispatched or deferred, then run the archive check per `lib/archive-rule.md`.

When a skill is actually run, `brain/skills-tour.md` gets the entry, written by the worker or by the skill that ran, not by this router.

## Rules

- This router writes nothing but memory entries.
- Never count installs as capability. If you catch yourself saying "you have 8 skills available," restate it as how many have produced something.
- Interactive only. See `lib/multica.md`.
