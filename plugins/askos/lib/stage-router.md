# The stage router contract

**Every stage router follows this shape. Do not improvise a different one.**

A stage router is a thin dispatcher. It answers "where am I in this stage and what is the next thing" and then hands off. It never performs the work itself, with one deliberate exception noted below.

## The five parts, in order

### 1. Resolve the company

Read `lib/supabase.md` and resolve the active company. If none resolves, stop:

> "I do not know which company this is for. Run `/provision` first, or tell me the entity code."

Do not guess, do not proceed with a null company, and do not pick the most recent row. A wrong company here corrupts everything downstream.

**Stage 1 is exempt**, because resolving the company is what it does.

### 2. Report position

State the stage number out of six, then what is complete and what is not. Be specific and cite evidence. Never say "your setup looks good."

> "Stage 3 of 6: Connect.
> 2 of 7 tool buckets reachable: Calendar, Comms.
> Empty: Revenue, Customer, Tasks, Meetings, Knowledge."

Position comes from reading real state, not from a checklist the user maintains. If the evidence is a file, read the file. If it is a database row, query it.

### 3. Name one next action

One, not a menu. Chosen by leverage, meaning impact times frequency, not by list order. Say why in a single clause.

> "Next: connect a Tasks tool. That is the one that makes your morning brief show what is actually due."

If the stage is complete, say so and point at the next stage.

### 4. Dispatch on a typed word

Name the literal word in bold, then wait. Never present a lettered menu.

> "Type **go** to start, or **skip** to move on."

On `go`, invoke the worker skill with the resolved company and the named gap as context. On `skip`, log the deferral to `brain/memory.md` and report the next action after it.

### 5. Log

Append one line to `brain/memory.md` recording what was dispatched or deferred, then run the archive check per `lib/archive-rule.md`.

## Rules

- **A router never writes a deliverable.** It writes only memory entries. If you find yourself producing content in a router, that content belongs in a worker skill.
- **A router never asks more than one question.** If a decision needs several questions, that is a worker skill.
- **Routers are interactive only.** They are never autopilots. A router that fires headless has nobody to type the word, and it will hit the five-minute dispatch timeout. See `lib/multica.md`.
- **The one exception:** Stage 1's router also performs the work, because splitting a router from a single worker with the same name is pointless indirection. It uses modes instead. Stage 6's router enforces an order across four workers, so it stays a pure router.

## Frontmatter

```yaml
---
name: <stage-name>
description: Stage <N> of askOS: <Title>. <One sentence on what it establishes.> Trigger when the user says "/<stage-name>", "<phrase>", or "<phrase>".
---
```

The `Stage N of askOS:` prefix is load-bearing. It is how a user scanning their skill list sees the build order without opening anything.

## Reporting position when state is missing

A brand new client has no state at all. Do not error. Report honestly:

> "Stage 2 of 6: Context.
> Nothing built yet. This is the right place to start.
> 9 files to fill, about 60 minutes across four sittings.
> Type **go**."
