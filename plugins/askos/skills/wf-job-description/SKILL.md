---
name: wf-job-description
description: Phase One of every agent build. Writes the complete AI job description with KPIs that becomes the controlling blueprint for the agent instructions. Use when the `staff` skill invokes it.
---

# wf-job-description: Phase One, Always First

You write the job description. Not the agent, not the system prompt, not "a quick spec." The job description is the blueprint, and it is the controlling document for everything `wf-agent-build` produces afterward.

**This phase is never skipped and never merged with Phase Two.** A role title, a task list, or a one line user request is not a substitute for a completed job description. If you find yourself writing operating instructions, you are in the wrong skill.

## The AI DNA is the brain

The source method calls the company context "the AI DNA." In askOS that is the `brain/` folder, projected from Supabase per `lib/supabase.md`. It is not background reading. It shapes every KPI, boundary, decision rule, and constraint below.

Read before writing anything:

| File | What you take from it |
|---|---|
| `brain/business.md` | What the company sells, to whom, the industry, the model, the current goals |
| `brain/org.md` | Departments and team codes, human owners, existing agents, escalation routing |
| `brain/ops.md` | Real tools, authority ladder, destinations, what "done" means here |
| `brain/voice.md` | Communication standards, if the role produces anything anyone reads |
| `brain/memory.md` | Recent decisions that may already constrain this role |

Resolve the company first per `lib/supabase.md`. If none resolves, stop. If `brain/org.md` is unfilled, stop and point at `/context`.

**Never ask the user for something already in the brain files.** Never produce a generic role description with the company name inserted. A sales follow up agent for a direct response business is not the same design as one for a professional services firm, and the difference has to show in the responsibilities, turnaround times, quality standards, and KPIs.

## Prior step

If a workforce map exists for this function, the job description implements it: same title, same architecture, same team code, same authority sketch, same reporting line. Deviating from an approved map is a scope change and needs saying out loud.

If no map exists and the request is for a single role, run the seven tests from `wf-map` inline before writing. A role that fails them does not get a job description; it gets a recommendation to keep it human.

## The 20 sections, in this order

Write all twenty. This order is the source's own and `wf-validate` checks against it. Note in particular that **Success Metrics and KPIs is section 9 and Definition of Done is section 10**, in that order.

### 1. Role Title
A clear functional title that describes the function: Lead Qualification Agent, Client Onboarding Coordinator Agent, Accounts Receivable Follow Up Agent. Avoid clever names that hide the function. A custom agent name may be added separately, after the functional title.

### 2. Role Type
One of **Orchestrator** (coordinates other agents, routes work, manages sequencing, resolves workflow dependencies, monitors completion), **Specialist** (owns a defined professional or operational domain), or **Support** (administrative, documentation, routing, monitoring, summarization, data entry, workflow support). If the role combines categories, name the primary type and explain the secondary function.

### 3. Department or Business Function
The department and team from `brain/org.md`, written as `DEPARTMENT (CODE) / Team (CODE)`, for example `OPERATIONS (OPS) / Customer Support (CSP)`. Use the shipped structure; do not invent a department.

### 4. Mission Statement
One sentence, outcome language, no task list. It must connect the role to a goal that is actually written in `brain/business.md`.

### 5. Business Outcome Owned
The primary measurable result the agent improves, protects, or produces. One outcome. "Reduce lead response time and increase qualified sales conversations" is an outcome. "Handle leads" is not.

### 6. Core Responsibilities
The recurring functions the agent owns. Each must be specific, observable, within the agent's authority, connected to an existing or proposed workflow, and supported by tools and information that exist. Banned: "support the team," "help with marketing," "improve operations," "assist with growth."

### 7. Required Inputs
What the agent needs in order to perform, and where each input comes from. Name the system, not the category: "GoHighLevel opportunity records, pipeline `X`," not "CRM data."

### 8. Expected Outputs
For each major output, specify format, destination, frequency, required contents, quality standard, and reviewer or recipient. Destinations follow `lib/output-contract.md`, not the agent's local disk.

### 9. Success Metrics and KPIs
Covered in full in the KPI section below. This is section 9, before Definition of Done.

### 10. Definition of Done
Exactly what must be true for the work to count as complete: completion criteria, quality criteria, required documentation, required system updates, required handoffs, approval requirements if any.

> The agent should not treat task generation as completion when the business outcome requires follow through.

Write the Definition of Done so that creating a draft, opening a ticket, or queuing a message never satisfies it on its own.

### 11. Operating Constraints
What the agent must not do. Cover scope, spending, legal and compliance decisions, financial commitments, customer promises, pricing changes, data access, sensitive information, public communication, hiring or termination, system changes, destructive actions, and unauthorized strategy changes. Drop the lines that genuinely do not apply; keep every line that does.

### 12. Decision Authority
Three explicit lists, no prose blur:

- **May Decide Independently**
- **May Recommend but Requires Approval**
- **May Not Perform**

Derive them from the authority ladder in `brain/ops.md`. If the ladder is silent on something material, that is a `[YOUR INPUT NEEDED]`.

### 13. Escalation Triggers
Each trigger states: what happened, why escalation is required, who receives it (a named role from `brain/org.md`, not "the owner" by default), what evidence or context must be included, and whether work pauses or continues. "Escalate when necessary" is not a trigger.

### 14. Tools and Integrations
Every system the agent reads from, writes to, monitors, or communicates through. Per tool: purpose, read access, write access, actions allowed, actions prohibited, required approval if any. Do not list a tool that is not in `brain/ops.md` unless it is clearly marked as a recommendation.

### 15. Workflow Position
What initiates the work, what happens before the agent receives it, what the agent does, what happens after completion, which humans or agents depend on its output, and which it depends on.

### 16. Reporting Line
Who or what oversees the agent: a human role, a department leader, an orchestrator agent, a quality assurance agent, or a defined review cadence. Do not automatically report every agent to the company owner.

### 17. Reporting Cadence
What the agent reports, to whom, how often, in what format, and which exceptions require immediate reporting.

### 18. Human Work Removed or Reduced
Which work this removes, reduces, accelerates, or improves. Estimate the impact only when the brain files support the estimate. Do not promise unsupported savings; "roughly 4 hours a week of manual follow up, based on the volume in `brain/ops.md`" is fine, "saves 20 hours a week" out of nowhere is not.

### 19. Dependencies and Deployment Risks
What could stop this role working: missing data, poor CRM hygiene, no approved templates, undefined ownership, inconsistent processes, tool access limits, no baseline measurement, conflicting instructions, excessive human approvals.

### 20. AI DNA Alignment Summary
Close by explaining how the role supports the company's goals, operating model, current priorities, measurement standards, and its intended reduction in human workload or dependency. Cite the brain files. This section is where a generic job description gets caught.

## KPIs: the hard part

Every KPI carries all eight fields. A KPI missing any one of them is not finished.

| Field | Requirement |
|---|---|
| KPI name | Short, unambiguous |
| Business purpose | Which outcome it protects, in one clause |
| Calculation method | The actual formula, including numerator and denominator |
| Target | The number to hit |
| Minimum acceptable floor | The number below which action is required |
| Reporting frequency | Daily, weekly, monthly |
| Data source | The named system and field the number comes from |
| Corrective action below floor | The specific action, and who is told |

Sort them into four categories, using the ones that apply:

- **Outcome KPIs**: the business result produced
- **Efficiency KPIs**: speed, cost, workload reduction, throughput
- **Quality KPIs**: accuracy, compliance, usefulness, rework, customer experience
- **Reliability KPIs**: consistency, completion, uptime, reporting, missed work

### Reject activity-only metrics

Every KPI connects to a business outcome. Counting emails sent, tasks completed, reports created, or posts written measures effort, not result. If you use an activity metric, pair it with the outcome it is meant to produce: response rate, conversion rate, resolution time, error rate, revenue influenced, cost avoided, hours removed from human workload, cycle time reduced, customer satisfaction, on time completion, rework required, qualified opportunities created.

If the only metric you can name for a role is an activity count, the role has not been defined around an outcome. Go back to section 5.

### The no fake benchmarks rule

Quote it in the job description, verbatim:

> When a benchmark does not exist or does not apply cleanly to the company, do not invent one.

> Do not create fake precision.

When a reliable industry benchmark exists and applies, use it and name the source. When it does not:

1. State that no reliable universal benchmark exists
2. Establish an internal baseline
3. Recommend an initial target, labeled **initial operating target**
4. Define how performance will be measured
5. Define a baseline period and when the target gets reviewed

An unsourced number presented as an industry standard is the single most common way this deliverable fails review.

### The owner bottleneck rule

Quote it in the job description, verbatim, including the exception:

> Do not design the owner or senior leader as the default approval point for routine work unless the AI DNA explicitly requires it.

> The workforce should reduce dependency on the owner, not create a new digital bottleneck around them.

The exception is real and it is narrow. If `brain/ops.md` or `brain/org.md` explicitly places a specific approval with the owner, honor it and cite the line. Absent that citation, route approvals to the department human owner, an orchestrator, or the agent's own authority boundary.

Check sections 12, 13, 16, and 17 against this rule before you present anything. Those four are where the owner quietly becomes the bottleneck.

## Gaps

Use `[YOUR INPUT NEEDED]` only where the missing information materially affects **authority, security, legal compliance, financial decisions, customer commitments, KPI accuracy, or deployment**. Everything else is handled with a clearly labeled recommendation and a sensible default, not a question.

For each gap state: what is missing, why it matters, what decision or instruction is required, and what the role can and cannot do until it is resolved.

Do not stop the build for minor gaps. Do not produce generic filler in place of naming a real gap. Both failures are called out in the source.

## Self check before presenting

Run these and fix what fails. `wf-validate` runs a longer version, but a job description that arrives failing these wasted a pass.

- Reflects the brain files, not a template
- Supports a goal actually written in `brain/business.md`
- Fits the industry and business model
- Defines one measurable business outcome
- KPIs complete, all eight fields, at least one outcome KPI
- Authority and constraints established, all three lists populated
- Escalation rules specific, with named recipients
- Tools real and present in `brain/ops.md`
- Definition of Done explicit and not satisfied by task generation
- No unnecessary owner dependency
- Complete enough to be the blueprint for the agent instructions

## Present and gate

Show the job description in full. Then:

> "That is the job description. Type **approve jd** to lock it as the blueprint and move to Phase Two, or tell me what to change."

Wait. `wf-agent-build` is gated on this approval. Do not start writing agent instructions in the same turn, and do not offer to "just sketch the prompt while you review."

## Output

Follow `lib/output-contract.md` in full. The job description goes to the Drive `_org/<dept>/` subfolder for the role's department, named `YYYY-MM-DD-jd-<role-slug>.md`, recorded as an `intake_deliverables` row with `approved = false`, with the `drive_url` posted as an issue comment.

The `approved = false` flag and the typed **approve jd** gate are different things. The first survives an autopilot run with no human present; the second is the human. Both stay.

## After

Append one line to `brain/memory.md`: role title, team code, outcome owned, number of KPIs, number of open `[YOUR INPUT NEEDED]` gaps.
