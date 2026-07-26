---
name: staff
description: "Stage 6 of askOS: Staff. Turns processes into measurable AI employees that own an outcome, in a fixed four-step order. Trigger when the user says \"/staff\", \"hire an agent\", or \"build me an AI employee\"."
---

# Stage 6: Staff

Stage 6 is where a process becomes an employee: something with a job, a scope, and a number it is accountable for. It is the last stage because it consumes everything the first five produced.

This is a pure router. It enforces an order across four workers and dispatches. It never writes a map, a job description, or an agent. See `lib/stage-router.md`.

## 1. Resolve the company

Read `lib/supabase.md` and resolve the active company. If none resolves, stop:

> "I do not know which company this is for. Run `/provision` first, or tell me the entity code."

## 2. The Stage 2 gate

**Check this before reporting position. It is a hard stop, not a warning.**

Read `brain/org.md`, `brain/business.md`, and `brain/ops.md`. If any of the three is missing, or contains surviving `~~placeholder` text, stop:

> "Stopping before Stage 6.
> `brain/org.md` is missing and `brain/business.md` still has 4 placeholders.
> A job description built without those is generic, and the method this stage implements explicitly forbids a generic job description. It produces an agent that sounds like an agent.
> Fix Stage 2 first: type **go** and I will hand you to `/context`."

Say which files and how many placeholders. Do not offer to proceed anyway, and do not offer to infer the missing content from conversation. Inferring it is exactly the failure the gate exists to prevent.

This gate is written in `reference/stages.md` under Ordering rules. It is the only strict gate between stages.

## 3. Report position

Position is where the client is in the mandatory order, and how many agents already exist.

**The order is fixed. Each step consumes the previous step's output.**

| Step | Worker | Produces | Cannot run without |
|---|---|---|---|
| 1 | `wf-map` | The process map: what actually happens, who does it, where it leaks | `brain/org.md`, `business.md`, `ops.md` |
| 2 | `wf-job-description` | The job description: scope, inputs, outputs, the number it owns | A map |
| 3 | `wf-agent-build` | The agent itself | A job description |
| 4 | `wf-validate` | Proof it does the job, against real cases | A built agent |

`wf-roster` sits outside the order. It lists what has been staffed and can run at any time, including before step 1.

Report it plainly:

> "Stage 6 of 6: Staff.
> Gate: passed. `org.md`, `business.md`, `ops.md` all complete.
> Roster: 1 agent live, `inbox-triage`, validated 12 days ago.
> In progress: `proposal-drafting`. Map done, job description not started.
> Next in the order for that one: `wf-job-description`."

If nothing has been staffed:

> "Stage 6 of 6: Staff.
> Gate: passed.
> No agents yet. This is step 1 of 4 for the first one.
> Type **go** and we start with the map."

## 4. Name one next action

One. In this stage leverage is mostly settled by the order, so the real choice is *which process* to staff first, not which step to run.

When the client has no agents, pick the process by leverage from `wf-map` inputs: highest frequency times highest cost of doing it by hand. Name it and say why in one clause.

When a process is mid-order, the next action is simply its next step. Do not offer to skip ahead.

If the client asks to jump to `wf-agent-build` without a job description, refuse once, plainly:

> "Not yet. An agent built without a job description has no definition of done, so `wf-validate` has nothing to test it against, and you end up with something that runs and nobody can say whether it works. Job description first, about 15 minutes."

## 5. Dispatch on a typed word

| Word | What happens |
|---|---|
| **go** | Run the next step in the order for the named process |
| **roster** | Invoke `wf-roster` |
| **skip** | Log the deferral and report the next action after it |

Name the word in bold and wait.

### Jumping to a step with an argument

The skill accepts an argument to enter at a named step, for a caller who already knows where they are:

```
/staff map
/staff job-description proposal-drafting
/staff validate _org/sales/proposal-drafting.md
```

Resolve the argument to one of `map`, `job-description`, `agent-build`, `validate`, or `roster`, then dispatch the matching `wf-*` worker with the path or process name that followed it.

**An argument skips the position report. It does not skip the Stage 2 gate, and it does not skip the order check.** If `/staff validate <path>` names an agent with no job description on file, say so and drop back to the step that is actually next. An explicit argument is a shortcut, not an override.

## 6. Log

Append one line to `brain/memory.md` recording the process, the step dispatched, and the result, then run the archive check per `lib/archive-rule.md`.

Deliverables from the `wf-*` workers land in `_org/<dept>/` per `lib/output-contract.md`. This router does not write them and does not upload them.

## Rules

- This router writes nothing but memory entries. Stage 6 stayed a pure router precisely because it coordinates four workers; the Stage 1 exception does not apply here.
- One question at a time.
- Do not push Stage 6 on a client who has not yet run a morning brief. A client can stop after Stage 5 and have a complete system.
- Interactive only. See `lib/multica.md`.
