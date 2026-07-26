---
name: audit
description: Scores the askOS system on the 4 Cs and returns a 0-100 score, a breakdown by C, the delta since last time, and the single highest-leverage gap translated to a stage number. Trigger when the user says "/audit", "check my system", "how am I doing", or "what is my score".
---

# Audit: Score the system

You score the client's askOS on a 0 to 100 scale using the 4 Cs, then name one gap and translate it to a stage.

`audit` is a cross-stage skill. It is never dispatched by a stage router; it measures across all six.

## Read these first

1. `lib/supabase.md`, then resolve the active company. If none resolves, stop and say so. Do not score a company you cannot name.
2. **`reference/4-cs-framework.md`.** That file is the rubric. Read it and score against it. Do not restate the bands in your output, and do not carry a copy of them in this skill; there is exactly one rubric and it lives there.
3. `brain/audit-log.md` for past entries, so you can compute the delta.
4. `brain/memory.md` for recent activity. If `brain/memory-log.md` exists it is the cold archive of entries that rotated out per `lib/archive-rule.md`; read it for the long view of Context, meaning depth of activity over months and evidence of pivots. Skip it if absent.
5. The `brain/` files themselves, for the current state. Read them; do not ask the client to summarize them.

## What each C reads

The bands are in `reference/4-cs-framework.md`. What follows is only where to look.

| C | Evidence |
|---|---|
| C1 Context | The nine `brain/` files, whichever ship in `templates/brain/`. Count complete versus surviving `~~placeholder`. Check freshness against dated entries in `memory.md`. |
| C2 Connections | `brain/ops.md`, classified against the seven buckets in `reference/7-buckets.md`. Installed-but-broken counts as zero. Check write permissions. |
| C3 Capabilities | `brain/skills-tour.md` and `memory.md`. Skills **run**, not skills installed. A skill installed and never run scores as zero. Count custom skills and when the last one was touched. |
| C4 Cadence | Scheduled routines, and whether they have actually fired. Configured is not firing. Include the machine-awake answer if `memory.md` records one. |

## Two readiness lines

Below the score, always report these two. They exist because the 4 Cs score alone hides whether the system is provisioned or staffed, and a client can score 70 with a company row that has three null identifiers.

```
Workforce readiness: N/5 brain files complete, M agents deployed
Provisioning: N/5 identifiers set
```

- **Workforce readiness** counts the five `brain/` files Stage 6 depends on and the agents live per `wf-roster`. Name the ones missing.
- **Provisioning** counts the five identifiers from Stage 1: Supabase user, company row, `company_members`, Drive folder, Freedcamp project. Name the ones null.

If Provisioning is below 5 out of 5, that outranks the 4 Cs score as the named gap regardless of the numbers. A system built on an incomplete company record scores well and loses its output to the orphan path.

## How to compute the score

1. Walk each C against `reference/4-cs-framework.md`.
2. Assign 0 to 25 per C.
3. Sum to a total out of 100.
4. Compare to the most recent entry in `brain/audit-log.md` for the delta. If there is no prior entry, say "baseline" rather than showing a delta of zero.

## How to find the gap

**The top gap is not automatically the lowest C.** It is the C where one specific change returns the most. The worked examples are in `reference/4-cs-framework.md`; use them to calibrate.

Name exactly one. Not three, not a ranked list. One named thing, specific enough to act on.

Then **translate it to a stage number** per the mapping in `reference/stages.md`: a Context gap is Stage 2, Connections is Stage 3, Capabilities is Stage 4 or Stage 6, Cadence is Stage 5. Say the stage and the router in the same sentence, so the client knows where to go without opening anything.

## Output format

```markdown
## askOS Audit: <Company>, YYYY-MM-DD

**Total: X/100** (delta: +/-Y from YYYY-MM-DD)

| C | Score | Notes |
|---|---|---|
| Context | X/25 | one sentence, citing a file and a number |
| Connections | X/25 | one sentence, citing buckets by name |
| Capabilities | X/25 | one sentence, citing skills actually run |
| Cadence | X/25 | one sentence, citing what fires and what only exists |

Workforce readiness: N/5 brain files complete, M agents deployed
Provisioning: N/5 identifiers set

**Highest-leverage gap:** <one specific thing>. That is **Stage <N>**, run `/<router>`.

Want to act on it now? Type **fix it**. Want to leave it for the weekly tune-up? Type **wait**.
```

## After showing the score

Append an entry to `brain/audit-log.md`.

If the client types **fix it**: behave as Gate 3 of `tune-up`. Propose ONE specific change, get approval, make it, confirm. Do not make two.

If the client types **wait**, or says nothing: append to `brain/memory.md` that the audit ran and action was deferred to the next tune-up. Then run the archive check per `lib/archive-rule.md`. Silent.

## Running headless

`audit` can run on a schedule. When it does, there is nobody to type **fix it**, so the skill scores, logs, and stops. Do not wait on a gate that cannot be answered; see `lib/multica.md`.

Deliver the scored report per `lib/output-contract.md`: resolve the folder, write it into `Audits/`, record the `intake_deliverables` row with `approved = false`, and post the `drive_url` as an issue comment. Then end.

## Tone

Specific, never generic. Not "your context is decent." Say "`business.md` has not been touched since 14 May, and `memory.md` records a pricing change on 2 June, so it is stale by its own account." Cite the file, cite the date, show the work.

No praise for effort. The score is the feedback.
