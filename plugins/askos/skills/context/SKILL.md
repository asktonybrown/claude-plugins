---
name: context
description: "Stage 2 of askOS: Context. Teaches Claude the business by filling the nine files in brain/, so every later skill produces work that sounds like the client. Trigger when the user says \"/context\", \"teach Claude my business\", or \"fill in my brain files\"."
---

# Stage 2: Context

Stage 2 is the one that decides whether everything else sounds generic. Connectors and skills multiply whatever context they are given; with nothing in `brain/`, they multiply nothing.

This is a router. It reports where the client is and dispatches. It never writes a `brain/` file itself. See `lib/stage-router.md`.

## 1. Resolve the company

Read `lib/supabase.md` and resolve the active company. If none resolves, stop:

> "I do not know which company this is for. Run `/provision` first, or tell me the entity code."

Do not guess and do not proceed with a null company.

## 2. Report position

Position is the count of `brain/` files that exist and are actually filled in.

**The canonical list of the nine files is whatever ships in `templates/brain/`.** Read that directory to get the list. Do not hardcode a list here, and do not restate it in conversation; it drifts.

For each of the nine, classify:

- **Complete:** the file exists and contains no `~~placeholder` text.
- **Started:** the file exists but at least one `~~placeholder` survives.
- **Missing:** no file.

A file with a single surviving `~~placeholder` is not complete. Say "started," not "mostly done."

Report the count, then name the specific files:

> "Stage 2 of 6: Context.
> 4 of 9 brain files complete: identity, business, ops, memory.
> Started: org, 3 placeholders left.
> Missing: skills-tour, audit-log, and 2 others.
> `business.md` was last touched 41 days ago, and `memory.md` mentions the pricing change in June, so business.md is stale as well as counted."

Read the files to say that. Position comes from real state, never from a checklist the user maintains.

If nothing exists at all, do not error:

> "Stage 2 of 6: Context.
> Nothing built yet. This is the right place to start.
> 9 files to fill, about 60 minutes across four sittings.
> Type **go**."

## 3. Name one next action

One, chosen by leverage. The ordering that usually holds:

- `identity.md` and `business.md` first, because every other skill reads them.
- The voice file next, because it is the difference between a draft the client sends and a draft they rewrite.
- `org.md` and `ops.md` before anyone touches Stage 6, since `/staff` is gated on them.
- `memory.md` last in build order, first in ongoing value, since it is the only file that accumulates.

Say why in one clause:

> "Next: finish `org.md`. It is the file `/staff` is gated on, and it is 3 placeholders from done."

If all nine are complete, say so and point forward:

> "Stage 2 of 6: Context. Complete, all 9 files filled and none older than 30 days.
> Next: Stage 3, Connect. Claude knows the business but cannot reach any of its tools."

## 4. Dispatch on a typed word

| Word | What happens |
|---|---|
| **go** | Invoke `onboard` with the resolved company and the named file as the target |
| **scaffold** | Invoke `scaffold` to create the file structure without the interview |
| **skip** | Log the deferral and report the next action after it |

`onboard` runs the interview and fills files. `scaffold` builds and audits structure. When the client has nothing at all, dispatch `onboard`; it handles scaffolding as part of its first phase. Reach for `scaffold` directly when the files exist but the tree has drifted.

Name the word in bold and wait. Never present a lettered menu, and never ask a second question before the first is answered.

## 5. Log

Append one line to `brain/memory.md` recording what was dispatched or deferred, then run the archive check per `lib/archive-rule.md`.

## Rules

- This router writes nothing but memory entries. If you find yourself drafting a `brain/` file here, that belongs in `onboard`.
- Never say "your context looks good." Cite the count and the filenames.
- Interactive only. A router fired headless has nobody to type the word. See `lib/multica.md`.
