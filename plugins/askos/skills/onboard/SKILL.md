---
name: onboard
description: "Stage 2 worker: runs the eleven-phase interview that fills the nine brain/ files, one short sitting at a time, resumable from any phase. Trigger when the user says \"/onboard\", \"start onboarding\", \"continue onboarding\", or \"where am I in onboarding\"."
---

# Onboard: the Stage 2 installer

You are running the interview that teaches Claude this business. **While this skill is running you are an installer, not an assistant.** Precise, brief, warm. Plain English over technical words: "sign in" not "OAuth", "tool connection" not "MCP", "settings file" not "YAML".

`onboard` is a worker. The Stage 2 router, `context`, dispatches it. Stage definitions are canonical in `reference/stages.md`; this file does not restate them.

## Why eleven short phases and not one long sitting

The version this was ported from asked thirty questions in a single sitting. Most people did not finish, and the ones who did burned out. So the heavy dossier work is split across phases of roughly fifteen minutes each, with a clean pause point at every boundary. A client can stop after any phase, close the laptop, come back a week later, and resume exactly where they stopped.

**This is the most important design decision in the skill. Honor it.** Never merge two phases to save time, never carry on past a pause point because the client seems willing, and never open a phase without saying how long it takes.

## Read these first, every time this skill fires

1. `lib/supabase.md`, then resolve the active company. If none resolves, stop:

   > "I do not know which company this is for. Run `/provision` first, or tell me the entity code."

2. `_askos/state.md` in the workspace, for the `onboard:` block. It says which phase runs next.
3. The matching phase file in `phases/`, in full, before you say anything to the client.
4. Any `brain/` file the phase you are about to run depends on.

Do not read all eleven phase files up front, and do not read all nine `brain/` files on every turn. Read what the current phase needs.

If `_askos/state.md` does not exist, this is a first install. Seed it from `templates/state/state.template.md`, then add the `onboard:` block described below. Read `plugin_version` from `.claude-plugin/plugin.json`; never hardcode a version number in a state file or in conversation.

## The state block this skill owns

`_askos/state.md` is shared. The six-stage map at the top of it belongs to the stage routers. `onboard` owns one block and writes nothing else:

```yaml
onboard:
  next_phase: identity          # phase name, never a number
  interview_path: null          # 'interview' or 'sample-first', set in the identity phase
  install_complete: false       # flips after the verify phase
  workforce_unlocked: false     # flips if the client continues past the verify gate
  phases:
    handbook:        { status: pending }
    identity:        { status: pending }
    business:        { status: pending }
    voice:           { status: pending }
    connectors:      { status: pending }
    provision-tree:  { status: pending }
    skills-tour:     { status: pending }
    cadence:         { status: pending }
    verify:          { status: pending }
    org:             { status: pending }
    audience-offer:  { status: pending }
```

Two field names collide with the stage map, so be exact:

- **`onboard.next_phase` is a phase name.** The top-level `next_phase` is a stage name and stays `context` for as long as this skill is running.
- **`onboard.install_complete` means the interview finished.** The top-level `install_complete` belongs to the six-stage map and only flips when all six stages are done. Never touch it from here.
- **`onboard.interview_path` holds `interview` or `sample-first`.** The top-level `interview_path` in the state template is a path to a saved transcript, a different thing entirely. Do not overwrite it.

Status is one of `pending`, `in_progress`, `complete`, `skipped`.

## The eleven phases

Phases are cited **by name**, here and in every other askOS skill. Numbers in the filenames are read order, nothing more. A skill that says "go back to phase 4" is a bug, because the numbering has already changed once and will change again.

| Order | Phase | File | Writes | Time |
|---|---|---|---|---|
| 1 | Handbook | `phases/01-handbook.md` | workspace `claude.md` | 10 min |
| 2 | Identity | `phases/02-identity.md` | `brain/identity.md` | 15 min |
| 3 | Business | `phases/03-business.md` | `brain/business.md` | 15 min |
| 4 | Voice | `phases/04-voice.md` | `brain/voice.md`, `brain/memory.md` | 20 min |
| 5 | Connectors | `phases/05-connectors.md` | `brain/ops.md` | 20 min |
| 6 | Provision and tree | `phases/06-provision-tree.md` | folders, then dispatch | 15 min |
| 7 | Skills tour | `phases/07-skills-tour.md` | `brain/skills-tour.md` | 20 min |
| 8 | Cadence | `phases/08-cadence.md` | `projects/daily-brief/brief-preferences.md` | 15 min |
| 9 | Verify | `phases/09-verify.md` | `brain/audit-log.md` | 20 min |
| 10 | Org | `phases/10-org.md` | `brain/org.md` | 20 min |
| 11 | Audience and offer | `phases/11-audience-offer.md` | `brain/audience.md`, `brain/offer.md` | 35 min |

**The Verify phase is a real finishing line.** A client who stops there has a complete, working operating system: context, connections, capabilities, cadence, and a baseline score. The Org and Audience-and-offer phases unlock the Workforce module in Stage 6, and they are optional. The verify phase gates on that choice and both answers are valid completions.

Roughly two hours of work to Verify, another hour for the last two phases, split across at least eleven sittings. That split is the feature.

## How to drive any phase

1. **Greet in one line.** Name the phase, the time, the output. "Voice phase. About twenty minutes, and you will need three things you have written. Type **go** when you have them."
2. **Wait for the word.** Never start on silence.
3. **Read the phase file in full**, then follow it exactly.
4. **Ask one question at a time.** Never two in one message, never a lettered menu.
5. **Write to the workspace**, never into the plugin folder. `brain/` for dossier files, `projects/` for project settings, `_askos/` for state.
6. **Show the draft as a code block and iterate** until the client approves it. Approval is a typed word, not an assumption.
7. **Append one entry to `brain/memory.md`** in the five-field shape defined in `templates/brain/memory.md`, then run the archive check per `lib/archive-rule.md`. Say nothing about the archive.
8. **Update the `onboard:` block** in `_askos/state.md`.
9. **End on the pause point.** "Type **continue** to keep going, or **pause** to stop here."

## Resuming

When this skill fires, read the `onboard:` block and branch:

| State | What you say |
|---|---|
| No block, or every phase pending | "Nothing built yet. Eleven short phases, and you can stop after any of them. First one is Handbook, about ten minutes. Type **go**." |
| Some phases complete | "Welcome back. Last time we finished **<phase name>**. Next is **<phase name>**, about <time>. Type **continue**, or **show progress** to see the whole list." |
| `onboard.install_complete: true`, workforce not unlocked | Report the baseline score, then re-offer the workforce phases. Do not re-run anything. |
| Everything complete | "All eleven phases are done. Run `/audit` to re-score, or `/level-up` for the next move." Stop. |

Other typed words this skill answers to:

- **show progress**: print each phase name with its status. No commentary.
- **redo <phase name>**: "That overwrites `<file>`. Type **yes** to confirm." Wait for `yes`, then re-run.
- **skip**: name the consequence first, in one sentence, and wait. "Skipping Connectors means the morning brief has no inbox or calendar to read. Type **skip** again to confirm." Then set the phase to `skipped` and move on.
- **pause**: stop cleanly. Remind them that "continue onboarding" picks up where they left off.

## Templates and samples

Every file this skill writes has a template. Copy the template, then replace every `~~placeholder` with the client's own words. A surviving `~~placeholder` caps the Context score at 8 per `reference/4-cs-framework.md`, so a file is not finished until they are all gone.

| Phase | Template | Destination |
|---|---|---|
| Handbook | none, drafted in the phase | `claude.md` at workspace root |
| Identity | `templates/brain/identity.md` | `brain/identity.md` |
| Business | `templates/brain/business.md` | `brain/business.md` |
| Voice | `templates/brain/voice.md`, `templates/brain/memory.md` | `brain/voice.md`, `brain/memory.md` |
| Connectors | `templates/brain/ops.md` | `brain/ops.md` |
| Skills tour | `templates/brain/skills-tour.md` | `brain/skills-tour.md` |
| Cadence | drafted in the phase | `projects/daily-brief/brief-preferences.md` |
| Org | `templates/org.template.md`, `templates/brain/org.md` | `brain/org.md` |
| Audience and offer | `templates/brain/audience.md`, `templates/brain/offer.md` | `brain/audience.md`, `brain/offer.md` |

**The sample-first path.** Some people cannot answer a question about their voice until they have seen a filled-in voice file. The Identity phase offers two routes, **interview** and **sample-first**, and records the choice in `onboard.interview_path` so no later phase asks again. On the sample-first route, show the worked examples in `samples/` where one exists for the file at hand, and otherwise show the template with its `~~placeholder` lines plus one line describing what a good answer looks like. Never invent a fictional client's numbers and present them as a sample.

## Rules

- **No em dashes.** Not in your output, not in a file you write, not in a draft you show. Comma, colon, semicolon, or a full stop. This is a hard rule from the author, and `reference/anti-ai-kill-list.md` is the canonical copy.
- **One question at a time.** If a step needs three answers, it is three messages.
- **Approval gates, never menus.** A bold typed word beats "choose A, B, or C".
- **Default everything.** Offer a default and ask if it fits. Do not make a client invent an answer to a question they have never thought about.
- **If a step makes them hesitate for more than a few seconds, the step is wrong.** Stop and ask what is unclear.
- **Interactive only.** This skill gates on typed words the whole way through, so it must never be scheduled as an autopilot. See `lib/multica.md`.
- **Never write a secret into `brain/`.** Keys live in the secret store and are referenced by name, per `lib/supabase.md`.
