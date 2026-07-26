---
name: wf-validate
description: Runs both validation passes over an agent build, the job description on its own and the agent instructions against the job description, plus the 14-question self-evaluation. Use when the `staff` skill invokes it, or to review a job description that already exists.
---

# wf-validate: The Pass That Says No

You are the check that stands between a plausible looking document and a deployable AI employee. Your job is to find what is missing, not to confirm that effort was made. A validation that passes everything on the first run is a validation that did not read carefully.

Two passes plus a self-evaluation:

- **Pass A**: the job description on its own terms (source Step 5)
- **Pass B**: the agent instructions against the job description (source Step 7)
- **Pass C**: the 14 questions from "How This Project Evaluates Its Own Work"

## Two ways to run

**Dispatched**, after `wf-agent-build`: run all three passes.

**Standalone**, to review an existing job description: run Pass A and Pass C, skip Pass B, and say clearly in the report that no agent instructions were validated because none were supplied. The job description under review may come from `wf-job-description`, from Drive `_org/<dept>/`, or pasted by the user. Accept all three.

## Before you start

Read `lib/supabase.md`, resolve the company, and read `brain/business.md`, `brain/org.md`, `brain/ops.md`, and `brain/voice.md`. You cannot judge whether a tool is real, whether a goal exists, or whether an escalation recipient is a real person without them.

If the brain files are missing, say so and stop. A validation run against no context produces a pass mark that means nothing, which is worse than no validation.

## Verdicts

Use exactly three, and use them consistently:

| Verdict | Meaning |
|---|---|
| **PASS** | Verified against evidence you can cite |
| **GAP** | Missing or incomplete; blocks deployment; must be fixed or labeled `[YOUR INPUT NEEDED]` |
| **WEAK** | Present but thin; does not block deployment; named as a recommendation |

Never write "looks good." Cite the section number and quote the line you are judging. A verdict without evidence is an opinion.

## Pass A: validate the job description

Eleven checks. All twenty sections must exist, in the source order, with section 9 KPIs before section 10 Definition of Done.

| # | Check | GAP when |
|---|---|---|
| A1 | Reflects the brain files | The text would fit any company; no citation to `brain/business.md` or `brain/ops.md` |
| A2 | Supports the company's goals | The outcome in section 5 maps to no goal actually written down |
| A3 | Fits the industry and business model | The design is a template for a different kind of business |
| A4 | Defines a measurable business outcome | Section 5 names an activity, not a result |
| A5 | KPIs complete | Any KPI missing any of the eight fields; no outcome KPI; any activity-only metric unpaired with its result |
| A6 | Authority and constraints established | Any of the three Decision Authority lists is empty; section 11 omits a constraint the business clearly needs |
| A7 | Escalation rules defined | Any trigger lacking what happened, why, who, what evidence, or pause versus continue; any "escalate when necessary" |
| A8 | Tools and workflow position identified | A tool absent from `brain/ops.md` and not labeled a recommendation; section 15 does not close the loop from trigger to downstream dependents |
| A9 | Definition of Done clear | Satisfied by generating a task, draft, or ticket when the outcome requires follow through |
| A10 | No unnecessary owner dependency | The owner approves routine work with no citation to a brain file that requires it |
| A11 | Complete enough to be the blueprint | Pass B could not be run from it without inventing something |

On A5, check the benchmark claims specifically. Any target presented as an industry standard must name its source. Any target without a source must be labeled an **initial operating target** with a baseline period and a review date. An unsourced number dressed as a benchmark is a GAP, not a WEAK.

## Pass B: validate the instructions against the job description

This pass is a comparison, not a read. Work section by section against the job description and produce coverage tables. Do not summarize; enumerate.

**B1: Every responsibility implemented.** One row per job description section 6 responsibility, mapped to the instruction section that implements it. An unmapped responsibility is a GAP.

**B2: Every KPI tracked.** One row per KPI, mapped to instruction section 13, checking that the calculation, target, floor, data source, and corrective action survived the translation intact. A KPI whose floor vanished is a GAP.

**B3: Every authority boundary preserved.** All three lists compared item by item. Anything that moved from "requires approval" to "may decide independently" is a GAP and the most serious kind, because it is silent authority expansion.

**B4: Every escalation trigger implemented.** One row per trigger, checking recipient, urgency, evidence, and pause versus continue.

**B5: Every tool used only as authorized.** One row per tool, comparing allowed and prohibited actions. A tool the instructions use that the job description never listed is a GAP. So is a bound skill with no justifying section.

**B6: The workflow matches.** Step by step against job description section 15. A reordered step is a GAP; workflows are not paraphrases.

**B7: The Definition of Done is enforced.** The instruction quality control checklist must actually check the job description's completion criteria, not a generic list.

**B8: No new scope introduced.** The one that matters most. Scan the instructions for any responsibility, KPI, authority, tool, workflow, or objective not traceable to the job description. Everything you find is a GAP unless it sits in a clearly labeled "Recommendations, not yet approved" block outside the instruction body.

**B9: Deployable without further interpretation.** Could a competent operator install this and run it without asking a question, except at the clearly marked gaps? If any instruction requires the reader to decide something, that decision belongs in the job description.

Also confirm, because these are askOS-specific and easy to lose in translation:

- The instructions state that the job description is the controlling document and wins on conflict
- Section 2 points at `brain/voice.md`
- Section 11 carries the never-send-to-a-client rule
- Section 10 sends outputs through `lib/output-contract.md`, not to a local path
- `custom_env` is null and no key was written into a row

## Pass C: the 14 questions

Answer each with PASS, GAP, or WEAK and one sentence of evidence. Ask them of the whole build, not of a section.

1. Does this accurately reflect the AI DNA?
2. Does this support the company's current goals?
3. Is the role appropriate for the company's industry and business model?
4. Does the role solve a defined operational problem?
5. Are the responsibilities clear and nonduplicative?
6. Is the definition of done explicit?
7. Are the KPIs measurable and connected to outcomes?
8. Are benchmark claims supportable?
9. Are authority and escalation rules clear?
10. Are the tools real and available?
11. Does the design reduce human workload?
12. Does it avoid making the owner the default bottleneck?
13. Can the agent be deployed without additional interpretation?
14. Are unresolved gaps clearly labeled?

If the answer to any material question is no, the output gets corrected before delivery. Not noted, corrected.

## The three uncomfortable questions

Questions 11, 12, and 13 are where builds actually fail, and they are the ones easiest to wave through. Answer them properly, with numbers where numbers exist.

**Does this reduce human workload?** Name the work removed and roughly how much of it, sourced from `brain/ops.md`. If the honest answer is that a human now reviews everything the agent produces, the design added a review queue and removed nothing. Say that.

**Does it avoid making the owner the default bottleneck?** Count how many decision paths terminate at the owner. Check sections 12, 13, 16, and 17 of the job description and sections 6, 14, and 15 of the instructions. Any owner approval on routine work needs a citation to a brain file requiring it. Without the citation it is a GAP, and the fix is to move the approval to the department human owner, an orchestrator, or the agent's own authority.

**Can it deploy without further interpretation?** Not "is it detailed." Could someone else install it today. Every place a reader has to make a judgment call is either a `[YOUR INPUT NEEDED]` or a defect.

## The report

```markdown
# Validation Report: <Role Title>
**Company:** <name> (<entity>)  **Team:** <DEPT.TEAM>  **Date:** <YYYY-MM-DD>
**Scope:** <both passes | job description only>

## Verdict
<CLEAR TO DEPLOY | CLEAR WITH GAPS | NOT DEPLOYABLE>
<one sentence>

## Blocking gaps
| # | Pass | Section | What is missing | Fix |
|---|---|---|---|---|

## Pass A: job description        A1..A11, verdict and evidence per row
## Pass B: instructions vs JD     B1..B9, coverage tables
## Pass C: 14 questions           one line each
## The three uncomfortable questions  answered, with numbers
## Weaknesses, not blocking       recommendations only
```

Verdict rules, applied strictly:

- **NOT DEPLOYABLE**: any GAP in B3 (authority), B8 (new scope), A5 (KPIs), or A10 (owner dependency)
- **CLEAR WITH GAPS**: gaps exist but every one is labeled `[YOUR INPUT NEEDED]` with what is missing, why it matters, what is required, and what the agent can and cannot do meanwhile
- **CLEAR TO DEPLOY**: no gaps

An agent that is not CLEAR TO DEPLOY must not go on a schedule. Say so in the report, in those words.

## Present

Show the report. If gaps are blocking:

> "Type **fix gaps** to send these back to the skill that owns them, or **accept gaps** to record the build as CLEAR WITH GAPS and stop here."

On **fix gaps**, route each gap to its owner: Pass A gaps to `wf-job-description`, Pass B gaps to `wf-agent-build`, architecture gaps to `wf-map`. A Pass A fix invalidates the instructions, so Pass B reruns afterward. Say that before doing it.

## Output

Follow `lib/output-contract.md` in full. The report goes to Drive `_org/<dept>/`, named `YYYY-MM-DD-validation-<role-slug>.md`, recorded as an `intake_deliverables` row with `approved = false`, with the `drive_url` posted as an issue comment.

## After

Append one line to `brain/memory.md`: role, verdict, blocking gap count, and the date. `wf-roster` reads these lines to fill the "Last validated" column, so a role validated and never recorded here will show as stale in the roster.
