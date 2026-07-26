# The six stages of askOS

**This file is canonical. No skill restates the stage map; every skill links here.**

askOS is organized into six stages. A stage is a phase of building the operating system, and each has one router skill that reports where you are and dispatches the work.

| # | Stage | Router | What it establishes | Worker skills |
|---|---|---|---|---|
| 1 | **Provision** | `provision` | The client exists as a real record with real identifiers | `provision` (modes), `brand` |
| 2 | **Context** | `context` | Claude knows the business | `onboard`, `scaffold` |
| 3 | **Connect** | `connect` | Claude can reach the business's tools | `browse-connectors` |
| 4 | **Equip** | `equip` | Claude can do things beyond conversation | `browse-skills`, `add-skill`, `optimize` |
| 5 | **Operate** | `operate` | The system runs without being asked | `morning-brief`, `voice-writer`, `tidy-downloads`, `onboard-daily-brief`, `onboard-file-organization`, `brief-source-comms` |
| 6 | **Staff** | `staff` | Measurable AI employees own outcomes | `wf-map`, `wf-job-description`, `wf-agent-build`, `wf-validate`, `wf-roster` |

## Cross-stage skills

Three skills sit outside the stages because they measure and improve across all of them. They are never dispatched by a stage router.

| Skill | Role |
|---|---|
| `audit` | Scores the whole system, 0 to 100 on the 4 Cs. Names the highest-leverage gap. |
| `level-up` | Prescribes the single next move. Routes to whichever stage owns it. |
| `tune-up` | The weekly loop. One change per week, five approval gates. |

## Stage to 4 Cs mapping

The stages are a build order; the 4 Cs are a score. They are related but not identical, and conflating them causes confusion.

| Stage | Primary C it moves |
|---|---|
| 1 Provision | none directly; it is the precondition for everything |
| 2 Context | C1 Context |
| 3 Connect | C2 Connections |
| 4 Equip | C3 Capabilities |
| 5 Operate | C4 Cadence |
| 6 Staff | C3 Capabilities |

When `audit` names a gap, translate it: Context gap to Stage 2, Connections gap to Stage 3, Capabilities gap to Stage 4 or 6, Cadence gap to Stage 5.

## Ordering rules

- **Stage 1 is mandatory and first.** Every other stage resolves scope through the company record it creates. A skill that cannot resolve a company must stop and say so, not guess.
- **Stages 2 through 5 are ordered but not strictly gated.** A client can connect tools before finishing their voice file. The routers report what is incomplete rather than refusing.
- **Stage 6 is gated on Stage 2.** Workforce reads `brain/org.md`, `brain/business.md`, and `brain/ops.md`. Without them a job description is generic, which the source method explicitly forbids.
- **A client can stop after Stage 5** and have a complete, working system. Many should for the first month. Do not push Stage 6 on someone who has not yet run a morning brief.

## What a stage router does

Defined in full in `lib/stage-router.md`. In short: report position, name the next action, dispatch on a typed word, never do the work itself.
