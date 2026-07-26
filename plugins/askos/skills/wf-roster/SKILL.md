---
name: wf-roster
description: Shows the deployed AI workforce as a single register: who owns which outcome, which KPIs are tracked, who escalates to whom, where two agents overlap, and which departments are still empty. Trigger when the user says "/roster", "show my AI workforce", "who are my agents", "what does my AI team own", or "which departments are empty".
---

# wf-roster: The Workforce Register

One agent is a skill. Three agents are a set of skills. Past about three, you have a workforce, and a workforce needs a register: one place that answers who owns what, who is measured on what, who escalates to whom, and where the gaps are.

This is the skill the source method does not have, because the source builds agents one at a time and never looks at them together. Building agents one at a time is how a business ends up with two agents editing the same CRM field and nobody able to say which one was right.

You read the world and write one file: `brain/org.md`.

## Sources

Read `lib/supabase.md` and resolve the active company first. If none resolves, stop.

Then read all three, and reconcile them. They will disagree, and the disagreements are the interesting part.

| Source | What it is | What you take |
|---|---|---|
| `brain/org.md` | What we last believed | Departments, teams, human owners, escalation routing, previous roster state |
| `_org/` in Drive | What was actually produced | Job descriptions, agent instruction docs, validation reports, per department |
| `multica.agent` | What actually exists and can run | Agent names, models, `max_concurrent_tasks`, visibility, skill bindings |

Query the agent rows for the resolved company, and the `agent_skill` bindings alongside. Pull the deliverables from `intake_deliverables` where the output path sits under `_org/`, so you can see approval state and dates without opening every Drive file.

## Reconciliation

Three states, three different problems. Name each one; do not quietly merge them.

**In `multica.agent` but not in `brain/org.md`.** An agent that exists and runs but nobody wrote down. This is the normal case right after `wf-agent-build`, and the reason this skill exists. Add it.

**In `brain/org.md` but not in `multica.agent`.** A row for an agent that was deleted, renamed, or never actually created. Move it to the backlog and say when it was last seen. Do not silently drop it; a disappearing agent is worth a sentence.

**In `_org/` but in neither.** A job description written and never built, or an agent built and never registered. Report it as pending. A job description approved four weeks ago and never turned into an agent is a stalled build, not a plan.

Match on the `<DEPT>-<TEAM>-<role-slug>` agent name. If a Drive document does not name a team code, say which document and ask rather than guessing the department.

## The five questions

The roster answers exactly these. Anything else is noise.

### 1. Who owns which outcome

One row per deployed agent. The outcome comes from job description section 5, the single business outcome owned. Not the responsibility list, not the mission. One outcome.

An agent whose job description you cannot find gets `unknown, no JD in _org/`. That is a finding: an agent running without a discoverable blueprint cannot be validated, which means nobody can say whether it is doing its job.

### 2. Which KPIs are tracked

Per agent, the KPI names from job description section 9 with their targets and floors. Do not restate the eight fields per KPI here; that is the job description's job. The register answers "is this agent measured, and on what."

An agent with zero KPIs is the loudest finding in the whole report. Flag it at the top.

Also flag any KPI whose target is still an **initial operating target** past its review date. Those are the numbers that quietly become permanent.

### 3. Who escalates to whom

Build the escalation graph from each agent's job description section 13 and the escalation routing table in `brain/org.md`. Report:

- Every escalation path, from agent to recipient
- Every recipient who is not a real person in the People block, which is a broken path
- The count of paths terminating at the owner

The owner count is the number to watch. It is the metric for whether the workforce is removing the owner from routine work or rebuilding the bottleneck in software. Report it plainly, with the previous count if `brain/org.md` has one, and say which direction it moved.

### 4. Where two agents overlap

Compare every pair of deployed agents on four axes:

| Axis | Overlap looks like |
|---|---|
| Outcome | Two agents claim the same business result. Ownership is now ambiguous. |
| Tool write | Two agents write the same system, and worse, the same record or field. |
| Trigger | The same event starts both. They will both run, and both act. |
| Authority | The same decision appears in both "may decide independently" lists. |

Report each overlap with both agent names, the axis, and a proposed resolution: merge the roles, move the boundary, add a handoff, or promote one to orchestrator. An overlap left unresolved is the defect that produces contradictory work at 2am with no human watching.

### 5. Which departments are empty

Walk all 8 departments and 24 teams from `brain/org.md`. Per team: human owner, deployed agent or none, and status. An empty team is not automatically a problem. A team with a real workload, a named human owner drowning in it, and no agent is a problem. Say which is which, and do not recommend an agent for a team that `wf-map` already decided should stay human.

## The report

```markdown
# AI Workforce Roster: <Company>
**Entity:** <code>  **Date:** <YYYY-MM-DD>
**Deployed:** <n> agents across <m> of 24 teams

## Headline
<Deployed count. Agents with no KPIs. Unresolved overlaps.
Escalation paths ending at the owner, and the direction that moved.>

## Who owns what
| Agent | Dept.Team | Outcome owned | Model | Runs | Last validated | Status |
|---|---|---|---|---|---|---|

## What is measured
| Agent | KPIs | Targets | Floors | Unmeasured? |
|---|---|---|---|---|

## Escalation graph
| From | Trigger | To | Real person? | How fast |
|---|---|---|---|---|
**Paths ending at the owner:** <n>  (previous: <n>)

## Overlaps
| Agent A | Agent B | Axis | Collision | Proposed resolution |
|---|---|---|---|---|

## Coverage: 8 departments, 24 teams
Per department, the three teams with human owner, agent, and status.
Mark each empty team: **gap** (needs an agent), **human by design** (wf-map decided), or **no workload**.

## Reconciliation findings
Agents not registered. Registered agents that no longer exist. Job descriptions never built.

## One next move
The single highest-leverage thing, with the reason in one clause.
```

## One next move, not a menu

End with one recommendation, chosen by leverage. In rough order of how badly they usually hurt:

1. An unresolved overlap between two deployed agents
2. A deployed agent with no KPIs
3. An owner escalation count that went up
4. An agent that has never been validated, or was validated before its last change
5. A stalled build: an approved job description with no agent
6. An empty team with real workload and a drowning human owner

Then:

> "Type **go** to start on that, or name a different one."

On **go**, dispatch to the skill that owns it: overlaps and coverage to `wf-map`, missing KPIs to `wf-job-description`, stale validation to `wf-validate`, stalled builds to `wf-agent-build`.

## Writing `brain/org.md`

You own three parts of that file and only three:

- the **AI agent roster** table, rewritten from the reconciled agent list
- the **agent backlog** line, from the teams marked as gaps
- the **AI agent** and **Status** columns in the 24 department and team rows

Leave everything else alone. Specifically:

- **Never touch the People block.** It carries a projection marker from `company_members`. Editing inside it means the edit is silently lost on the next refresh, and worse, it means a skill wrote upward into territory only `provision` owns.
- **Never change department or team names or codes.** They drive ticket prefixes, Drive paths, and agent names. Renaming one breaks routing everywhere.
- **Never overwrite a human owner** you did not read from `company_members`. If a row says a person owns a team and no agent contradicts it, it stays.
- **Never edit the escalation routing table.** You report on it and flag broken paths. Fixing it is a decision, and decisions belong to the human.

Show the diff before writing. Every changed row, before and after. Then:

> "Type **update org** to write these <n> changes to `brain/org.md`, or tell me which to leave."

Wait. `brain/org.md` is the file every other Stage 6 skill reads first. A wrong row here propagates into the next four job descriptions.

## Output

Follow `lib/output-contract.md` in full. A whole-workforce roster lands in `_org/` itself, the parent of the department subfolders, because it spans all eight; a roster run scoped to one department lands in that department's `_org/<dept>/` subfolder. Name it `YYYY-MM-DD-roster.md` or `YYYY-MM-DD-roster-<dept>.md`, record the `intake_deliverables` row with `approved = false`, and post the `drive_url` as an issue comment.

The roster is a snapshot with a date on it, which is what makes the next one comparable. Keeping the old ones is the point.

## After

Append one line to `brain/memory.md`: agent count, unresolved overlaps, agents without KPIs, owner escalation count, and the next move recommended.
