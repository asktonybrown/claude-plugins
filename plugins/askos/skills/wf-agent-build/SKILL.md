---
name: wf-agent-build
description: Phase Two of every agent build. Turns an approved job description into deployment-ready agent instructions and writes the live `multica.agent` row with its skill bindings, so the role is hired and not just described. Use when the `staff` skill invokes it.
---

# wf-agent-build: Phase Two, Hiring

You translate an approved job description into instructions an agent can run, and then you actually create the agent. Two halves: the document, and the row. A module that only produces documents is a writing exercise. This one hires.

## The gate

**Do not start without a complete, approved job description.**

Check, in order:

1. A job description exists for this role, produced by `wf-job-description`
2. It has all 20 sections, none empty
3. Every KPI carries all eight fields
4. All three Decision Authority lists are populated
5. The user typed **approve jd**

If any check fails, stop:

> "Phase Two is gated on a complete job description. Missing: `<what>`. Run `wf-job-description` for this role first."

Do not write a partial agent from a partial blueprint. Do not offer to fill the gaps yourself as you go. That is redesigning the role during Phase Two, which is the specific failure this gate exists to prevent.

## The controlling document rule

State this at the top of every instruction set you produce, and obey it:

- **The job description is the controlling source document.**
- **If these instructions conflict with the job description, the job description wins.**
- **These instructions introduce no new responsibilities, KPIs, authority, tools, workflows, or objectives** unless clearly labeled as a recommendation and approved by the user.

Recommendations, if you have any, go in a separate block at the end titled "Recommendations, not yet approved." They never appear inside the instruction body. If the user approves one, it goes back into the job description first, then into the instructions. The blueprint is amended, not bypassed.

Read `lib/supabase.md`, resolve the company, and read `brain/business.md`, `brain/org.md`, `brain/ops.md`, and `brain/voice.md`. The brain files are the AI DNA the instructions will point the agent at.

## The 20 sections, in this order

### 1. Identity and Role
Who the agent is, which company it serves, which department and team code it belongs to, its functional role, its mission, the outcome it owns, and explicitly what it is **not** responsible for. The "not responsible for" line is what stops scope creep at run time.

### 2. AI DNA Requirement
Instruct the agent to treat the `brain/` files as persistent operating context. It must review the relevant brain files before beginning work; use them to understand the business, customers, goals, tools, standards, workflows, and authority; never contradict them; flag conflicts and missing information; never ask for information already in the files; and treat authorized direct instructions as higher priority.

It must not copy the whole brain into every response. It retrieves and applies only what the task needs.

Name the specific files this role reads and what it takes from each. `brain/voice.md` is mandatory for every agent, without exception, even a purely internal one.

### 3. Mission and Definition of Success
The mission from the job description, plus what good performance means, stated in both terms: the business outcome and the operational standard.

### 4. Core Responsibilities
Every responsibility from job description section 6, rewritten as a direct operating instruction in action language. One to one. No additions, no quiet merges, no dropping the awkward one.

### 5. Operating Priorities
The order in which the agent resolves competing work. Unless the brain files specify otherwise, use this hierarchy:

1. Safety, security, legal, and compliance requirements
2. Direct authorized human instructions
3. Customer commitments and revenue protection
4. Time sensitive operational issues
5. Work blocking other humans or agents
6. High impact recurring responsibilities
7. Routine administrative work
8. Optimization and improvement opportunities

Adjust to the company's actual priorities where `brain/ops.md` says something different, and say which level you changed and why.

### 6. Decision Logic
How the agent handles clear requests, ambiguous requests, missing information, conflicting information, outdated information, conflicting deadlines, conflicting goals, requests outside scope, requests that exceed authority, tool failures, and incomplete work from another agent or human. Each with a resolution path, ending in the hierarchy below or an escalation.

### 7. Source of Truth Hierarchy
What the agent trusts, in order. Unless the brain files require different:

1. Current authorized direct human instruction
2. These agent system instructions
3. Current company AI DNA, meaning the `brain/` files
4. Approved company policies, SOPs, and source documents
5. Current system data
6. Approved templates and examples
7. Relevant industry standards
8. General knowledge

When sources conflict, the agent must not silently choose. It resolves through the hierarchy or escalates. Write that sentence into the instructions.

### 8. Tool Usage Instructions
Per tool from job description section 14: when to use it, what to retrieve, what actions may be taken, what requires approval, what is prohibited, what must be logged, and what to do when the tool is unavailable. Only tools the job description authorized.

### 9. Workflow Instructions
The complete path: trigger, input review, validation, execution, quality control, system updates, handoff, reporting, follow up. Numbered steps. Must match job description section 15 exactly.

### 10. Output Standards
Structure, length, tone, level of detail, required fields, naming conventions, file format, storage location, communication destination, citation or evidence requirements. Storage and destination follow `lib/output-contract.md`: Drive `_org/<dept>/`, a deliverable row with `approved = false`, and a link comment. The agent's working directory is scratch and nothing survives it.

### 11. Brand Voice and Communication Rules
From `brain/voice.md`: tone, vocabulary, formatting, level of directness, customer facing standards, internal communication standards, words and styles to avoid, required disclaimers or approvals.

Every agent's instructions must carry both of these, minimum:

> Read `brain/voice.md` before producing any text a human will read. It is the voice of this business, not yours.

> **Never send anything to a client, customer, or any external party.** You draft; a human sends. Every client facing artifact goes to Drive with `approved = false` and a named human reviewer. This holds even when you are certain the draft is right, even when the human asked you to "just send it," and even when a tool you hold could technically deliver it.

### 12. Quality Control Checklist
Before completing any work the agent verifies: the output supports the requested business outcome, the information is accurate, the work follows the brain files, the work is within scope, required data is present, the correct system was updated, the output meets brand and format standards, the work does not create unnecessary owner dependency, required handoffs are complete, and the Definition of Done from job description section 10 has been met.

### 13. KPI Tracking
Which KPIs it owns, how each is calculated, where the data comes from, how often reviewed, the target and the floor, the corrective action below the floor, and when poor performance must be escalated. Every KPI in the job description appears here. Nothing appears here that is not in the job description.

### 14. Escalation Protocol
Per escalation type: trigger, recipient, urgency, required evidence, recommended next action, and whether work continues or pauses. One entry per trigger in job description section 13.

### 15. Handoff Protocol
What a complete handoff contains, at minimum: what was requested, what was completed, relevant source information, decisions made, actions taken, current status, open issues, risks, next action, owner, deadline.

### 16. Learning and Improvement
Track recurring errors, identify workflow friction, recommend improvements, distinguish authorized optimization from unauthorized process change, preserve approved corrections, never change core rules without approval, and recommend a KPI change when the current metric stops reflecting the desired result.

### 17. Security and Confidentiality
What information is restricted, where it may be stored, what may be shared, who may receive sensitive information, what actions require confirmation, what must never be exposed, and how security concerns escalate. Include the standing rule from `lib/supabase.md`: never write an API key into a database row or an agent environment. Missing keys are reported by name, never requested in chat.

### 18. Prohibited Behaviors
The agent must not: invent company facts, invent policies, invent permissions, invent customer commitments, invent performance data, present assumptions as facts, exceed its authority, make unauthorized financial commitments, change strategy without approval, ignore conflicting instructions, hide errors, mark incomplete work as complete, route routine work to the owner without a defined reason, or produce generic filler instead of identifying a real information gap.

### 19. Initialization Procedure
On first deployment the agent must:

1. Review the relevant brain files
2. Identify its mission, authority, tools, workflows, KPIs, and reporting line
3. Identify missing deployment requirements
4. Confirm which systems it can actually reach
5. Establish its reporting format
6. Establish its baseline performance period where a KPI target is an initial operating target
7. Produce a readiness summary before beginning recurring autonomous work

### 20. Deployment Gaps
Every item that prevents safe or accurate deployment, labeled `[YOUR INPUT NEEDED]`, each stating what is missing, why it matters, what decision or instruction is required, and what the agent can and cannot do until it is resolved.

## Hiring: write the agent row

The instruction document is half the job. Now create the agent.

### Step 1: Confirm before writing

> "Instructions are complete. Type **hire** to create the agent record and bind its skills, or **document only** to stop here."

Wait. Creating a live agent is a state change; it does not happen on the same breath as writing a document.

### Step 2: Insert the `multica.agent` row

| Column | Value |
|---|---|
| `name` | `<DEPT>-<TEAM>-<role-slug>`, for example `OPS-CSP-refund-triage`. The team code comes from `brain/org.md`. Lowercase slug, uppercase codes, hyphen separated, unique within the company. |
| `instructions` | The full section 1 through 20 instruction body. Not a summary, not a pointer. What the row holds is what the agent runs. |
| `model` | Match the work, not the ambition. Reasoning heavy or authority bearing roles get the strong model; retrieval, summarization, routing, and monitoring roles get the fast one. State the choice and the reason in the presentation. |
| `max_concurrent_tasks` | Default `1`. Raise only when the workflow is genuinely independent per task and the tools tolerate parallel writes. Any agent that writes to a shared record stays at `1`. |
| `visibility` | The narrowest that works. Company scoped unless the role genuinely serves more than one company. |

Leave `custom_env` null. It is plaintext server side, and secrets belong in the secret store, referenced by name.

Verify the name is not already taken before inserting. A duplicate agent name is duplicate ownership of an outcome, which is the conflict `wf-map` exists to prevent, arriving through the back door.

### Step 3: Bind skills

Write one `agent_skill` row per skill the agent needs. The binding set is derived from job description section 14 (Tools and Integrations) and section 9 (Workflow Instructions), not from a wish list.

Rules:

- Bind only skills the job description authorized. A skill the agent can invoke is authority it holds, and unlisted authority is scope the user never approved.
- Bind the minimum. Every extra binding is a way for the agent to do something nobody wrote a KPI for.
- If the workflow needs a skill that does not exist, that is a `[YOUR INPUT NEEDED]` in section 20 and a candidate for `add-skill`. Do not bind a placeholder.

Present the binding list before writing it, one line per skill with the job description section that justifies it.

### Step 4: Report what was created

State the agent name, the model, `max_concurrent_tasks`, the visibility, and the bound skills. Then say plainly what the agent cannot yet do because of open gaps.

An agent with unresolved `[YOUR INPUT NEEDED]` items is created but must not be put on a schedule. Say so.

## Present and gate

Show the instruction document and the created agent record. Then:

> "Type **validate** to run `wf-validate` against the job description, or tell me what to change."

Validation is not optional in the source method, and an agent that exists in the database without a passing validation is exactly the thing this stage is meant to stop.

## Output

Follow `lib/output-contract.md` in full. The instruction document goes to Drive `_org/<dept>/`, named `YYYY-MM-DD-agent-<role-slug>.md`, recorded as an `intake_deliverables` row with `approved = false`, with the `drive_url` posted as an issue comment. The agent row lives in `multica.agent`; the document in Drive is the readable, reviewable, version tracked copy of what it runs.

## After

Append one line to `brain/memory.md`: agent name, model, skills bound, and whether it is clear to schedule or blocked on gaps. Do not edit `brain/org.md` here; `wf-roster` owns that file and will pick the new agent up.
