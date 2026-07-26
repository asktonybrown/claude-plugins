---
name: connect
description: "Stage 3 of askOS: Connect. Gives Claude reach into the tools the business already runs on, so it works from live data instead of what it was told. Trigger when the user says \"/connect\", \"connect my tools\", or \"what should I plug in\"."
---

# Stage 3: Connect

Stage 3 turns Claude from something that knows the business into something that can see it. A morning brief without a Tasks connector is a guess with a nice heading.

This is a router. It reports coverage and dispatches to `browse-connectors`. It never enables a connector itself. See `lib/stage-router.md`.

## 1. Resolve the company

Read `lib/supabase.md` and resolve the active company. If none resolves, stop:

> "I do not know which company this is for. Run `/provision` first, or tell me the entity code."

## 2. Report position

Position is the state of the seven tool buckets. **The buckets are defined in `reference/7-buckets.md`. Read it. Do not restate the bucket table in conversation and do not paraphrase it here;** the user does not need the catalog, they need to know which of theirs are empty.

Read `brain/ops.md` and classify each of the seven:

| Class | Test |
|---|---|
| **Filled** | A named tool, connected, and Claude can pull live data from it |
| **Stub** | A tool is named in `ops.md` but is not connected, or is connected and failing |
| **Empty** | No tool named, or the entry still says "none" |

A connector that is installed but broken is a Stub, not Filled. A bucket the client genuinely does not use is still Empty; note it as deliberate rather than promoting it.

Report the counts and name the buckets:

> "Stage 3 of 6: Connect.
> Filled, 2 of 7: Calendar, Comms.
> Stub, 1: Tasks. `ops.md` says ClickUp, and it is not connected.
> Empty, 4: Revenue, Customer, Meetings, Knowledge.
> The Tasks stub is the loud one. You wrote down where your work lives and I still cannot see it."

If `brain/ops.md` does not exist, do not error. Say Stage 2 has not reached `ops.md` yet, and that Stage 3 has nothing to read until it does. Point at `/context`, then stop.

## 3. Name one next action

One bucket, chosen by leverage. Leverage here is impact times frequency, which in practice means: how many skills does this bucket unlock, and how often do they run.

The ordering that usually holds:

- Promote a **Stub** before filling an **Empty**. The client already told you the tool; connecting it is minutes, and it removes a lie from `ops.md`.
- Among Empties, Tasks usually wins, because it is what makes the daily brief show what is actually due rather than what is merely scheduled.
- Revenue and Customer win instead when the client's stated constraint is pipeline rather than throughput. Read `brain/business.md` before you decide.

Say why in one clause:

> "Next: connect the Tasks bucket. That is the one that makes your morning brief show what is actually due."

Also check permissions while you are counting. If any connector has send or delete set to act without asking, that outranks everything above:

> "Next: change Gmail send from act-without-asking to ask-first. Everything else can wait a week; this one can email a client without you."

If all seven are Filled with safe permissions, say so and point at Stage 4.

## 4. Dispatch on a typed word

| Word | What happens |
|---|---|
| **go** | Invoke `browse-connectors` with the resolved company and the named bucket as context |
| **skip** | Log the deferral and report the next action after it |

Name the word in bold and wait.

## 5. Log

Append one line to `brain/memory.md` recording the bucket dispatched or deferred, then run the archive check per `lib/archive-rule.md`.

When a connector actually lands, `brain/ops.md` gets updated by the worker, not by this router. If the destination fields change, refresh the projection per `lib/supabase.md`.

## Rules

- This router writes nothing but memory entries.
- Never say "you have decent coverage." Say the numbers and the bucket names.
- One question at a time. If deciding between two buckets needs a conversation, that conversation belongs in `browse-connectors`.
- Interactive only. See `lib/multica.md`.
