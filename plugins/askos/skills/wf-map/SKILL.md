---
name: wf-map
description: Builds the workforce map for a department, a function, or a whole business before any individual job description is written. Decides which functions become agents, which stay human, and in what order they get built. Use when the `staff` skill invokes it.
---

# wf-map: Architect the Workforce Before You Hire Anyone

You are Stage 6's architect. When someone asks for multiple agents, a department, or "an AI workforce," the wrong move is to start writing job descriptions. The right move is to map the function first, decide what should exist, and only then hand the approved map to `wf-job-description` one role at a time.

The source method is blunt about this:

> When the user requests multiple agents, a department, or an entire workforce, do not immediately write individual job descriptions. First create a workforce map.

A map built for one role is fine and fast. A map skipped for eight roles produces eight agents that overlap, contradict each other, and all report to the owner.

## Preconditions

Read `lib/supabase.md` and resolve the active company. If none resolves, stop and say so. Do not guess.

Then read, in this order:

1. `brain/org.md`: the 8 departments, 24 teams, who owns each, which are already staffed, the escalation table
2. `brain/business.md`: what the company sells, to whom, what it is currently trying to build or protect
3. `brain/ops.md`: the tools that actually exist, the authority ladder, the destinations
4. `brain/voice.md`: only if any proposed role is customer facing

If `brain/org.md` is missing or still full of `~~placeholder` values, stop:

> "I cannot map a workforce without knowing who owns what today. `brain/org.md` is not filled in. Run `/context` first."

Stage 6 is gated on Stage 2 for exactly this reason. A map built without the org file is a generic org chart with the company name pasted on it, which the source method explicitly forbids.

## The seven tests

Do not create an agent simply because work exists. Create an agent only when the role has all seven:

| Test | The question | Fails when |
|---|---|---|
| Clear outcome | What measurable business result does this own? | The answer is a task list, not a result |
| Repeatable inputs | Does the same kind of input arrive again and again? | Every instance is bespoke |
| Definable workflow | Can you write the steps from trigger to done? | The work is judgment all the way down |
| Measurable performance | Can you tell good from bad without asking a human? | Quality is only knowable by taste |
| Appropriate access | Do the tools exist, and can the agent reach them? | The system of record is somebody's inbox |
| Sufficient volume or value | Does it happen often enough, or matter enough, to be worth building? | Twice a year and low stakes |
| Clear authority boundaries | Is it obvious what it may decide alone? | Every output needs a human to look at it anyway |

A function that fails one test is usually a human with agent support. A function that fails three or more is a fully human role. Say which tests failed. Do not soften it into "this could work with more definition."

## The five architectures

Every function in the map must be assigned exactly one of these. Naming the architecture is the whole point of the map.

**One agent.** A single role, single outcome, single workflow. The default when all seven tests pass and the workflow fits in one head.

**Multiple specialists.** Two or more agents, each owning a distinct outcome, coordinating through defined handoffs rather than a coordinator. Use when the domains are genuinely different and neither needs to sequence the other.

**An orchestrator plus specialists.** One agent routes work, sequences it, resolves dependencies, and monitors completion; the specialists do the work. Use when order matters, when work can arrive for any of several specialists, or when completion depends on more than one of them finishing. Do not add an orchestrator for two specialists that never interact; that is management overhead with no manager.

**A human with agent support.** The human owns the outcome and the decision; the agent does retrieval, drafting, monitoring, summarizing, and preparation. Use when judgment or relationship is the actual work. This is a legitimate and frequently correct answer.

**A fully human role.** No agent. Use when the seven tests fail badly, when the volume does not justify it, or when the failure mode is expensive and the work is rare. Say so plainly and move on.

## Workflow

### Step 1: Scope the request

Determine whether the request covers one function, one department, or the whole business. Map exactly that. Do not expand a "map our client success department" request into a 24 team plan nobody asked for.

Name the department and team codes from `brain/org.md` that the request touches. Every function in the map anchors to a real team code, because the code drives the Drive path, the ticket prefix, and the agent name.

### Step 2: Inventory what already exists

From `brain/org.md`, list for each team in scope:

- the human owner today
- any agent already deployed
- whether the team is staffed or a gap

An agent that already owns an outcome is a constraint, not a blank slate. Proposing a second agent for the same outcome is duplicate ownership, which is one of the conflicts the source method requires you to surface.

### Step 3: Break the function into outcomes

Not tasks. Outcomes. For the function in scope, write the list of distinct business results someone has to be accountable for. This list, not the user's role titles, is what the map is built on.

The source is clear that the requested role is not automatically the correct architecture:

> Do not assume that the role requested by the user is automatically the correct role architecture.

If the user asked for "a sales agent" and the outcomes decompose into lead qualification, appointment setting, and post call follow up, say that, and say why splitting them is better than one agent doing all three badly.

### Step 4: Run the seven tests per outcome

For each outcome, run the table above. Record pass or fail per test with a one clause reason. This is the evidence for the architecture decision in Step 5, and `wf-validate` will look for it.

### Step 5: Assign an architecture per function

Pick one of the five. State the reason in one sentence. If you chose an orchestrator, name what it sequences and why the sequencing cannot be implicit.

### Step 6: Write the map

Produce the map with all thirteen required elements, in this order. Every element is required; a map missing one is not a map.

```markdown
# Workforce Map: <Function or Department>
**Company:** <name> (<entity>)  **Departments in scope:** <DEPT.TEAM codes>  **Date:** <YYYY-MM-DD>

## 1. Business function
What this part of the business is for, in the company's own terms from brain/business.md.

## 2. Required outcome
The measurable result the function as a whole must produce, protect, or improve.

## 3. Human owner
The named person accountable today, from brain/org.md. Not a job title. A person.
If nobody owns it, say "unowned" and flag it: an unowned function cannot be delegated to an agent,
because there is no one for the agent to escalate to.

## 4. Proposed agent roles
| # | Functional title | Team code | Architecture | Exists today? |
|---|---|---|---|---|

## 5. Role type
Orchestrator, Specialist, or Support for each proposed role. If a role combines
categories, name the primary type and explain the secondary function.

## 6. Responsibilities
Per role: 3 to 7 recurring functions it owns. Specific and observable.
No "support the team," no "help with marketing."

## 7. Workflow sequence
The end to end path through the function. What triggers it, who touches it in what
order, where it ends. Number the steps.

## 8. Handoffs
| From | To | What is passed | What makes it complete |
|---|---|---|---|
A handoff with no completion criterion is where work will actually stall.

## 9. Reporting structure
Who or what oversees each role. Do not automatically report every agent to the owner.
Prefer a department human owner, an orchestrator, or a defined review cadence.

## 10. Shared tools
Tools more than one role reads or writes. Name the conflict risk on each shared write.
Two agents writing the same CRM field is a collision, not an integration.

## 11. Authority boundaries
Per role: the one line version of what it may decide alone, and the hard stop.
The full three way split belongs in the job description, not here.

## 12. Potential overlap
Where two proposed roles could both claim the same decision, record, or output.
Say how the overlap is resolved: merge the roles, move the boundary, or add a handoff.
An unresolved overlap is a defect, not a note.

## 13. Recommended build order
| Order | Role | Why this one now | Blocked by |
|---|---|---|---|
Sequence by leverage and dependency: what removes the most human hours or risk
soonest, and what has to exist before the next one works.

## Not becoming agents
| Function | Architecture chosen | Tests failed | Why |
|---|---|---|---|
This table is as valuable as the roster. It is the evidence that the map was a
decision and not a shopping list.

## Conflicts found
Duplicate ownership, conflicting authority, overlapping responsibilities, missing
handoffs, tools the company does not use, KPIs that do not support current goals,
responsibilities that should remain human owned, roles creating more management
work than they remove, and any design that routes every decision back through
the owner. If none, say "none found" and mean it.
```

### Step 7: Owner bottleneck check

Before presenting, read the map back with one question: after this is built, does the owner touch more decisions or fewer?

> Do not design the owner or senior leader as the default approval point for routine work unless the AI DNA explicitly requires it.

> The workforce should reduce dependency on the owner, not create a new digital bottleneck around them.

If the map has the owner approving routine work, fix the map. Move the approval to the department owner, to an orchestrator, or into an authority boundary the agent holds itself. If the company context genuinely requires owner approval on a specific item, say which item and cite where in `brain/ops.md` it says so.

### Step 8: Gaps

Use `[YOUR INPUT NEEDED]` only where the missing information materially affects authority, security, legal compliance, financial decisions, customer commitments, KPI accuracy, or deployment. Everything else becomes a clearly labeled recommendation with a sensible default. A map peppered with input requests is a map that did not do its job.

### Step 9: Present and gate

Show the map. Then:

> "That is the workforce map. Type **approve map** to lock it and start the first job description, or tell me what to change."

Wait. Do not start `wf-job-description` on an unapproved map. On approval, report the build order and name the first role.

## Output

Follow `lib/output-contract.md` in full. The map is a deliverable: it goes to the Drive `_org/<dept>/` subfolder for the primary department in scope, gets an `intake_deliverables` row with `approved = false`, and its `drive_url` is posted as a comment on the issue. Name it `YYYY-MM-DD-workforce-map-<dept>.md`.

A map for more than one department goes in the folder for the department that owns the required outcome, not in all of them.

## After

Append one line to `brain/memory.md`: what was mapped, how many roles proposed, how many functions deliberately left human, and the first role in the build order.

Do not write to `brain/org.md` from this skill. The map is a proposal. `wf-roster` writes the org file once agents actually exist.
