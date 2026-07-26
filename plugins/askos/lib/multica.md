# Headless and interactive: how a skill behaves in each mode

**Every skill declares which mode or modes it supports. A skill that behaves the same way in both has almost certainly got the headless side wrong.**

askOS runs in two execution contexts. In **interactive** mode a person is present, reading output and typing words. In **headless** mode a scheduled task fired on the Multica daemon, nobody is watching, and whatever the skill produces has to survive on its own.

The two are not the same skill with a different audience. They have different limits, different failure modes, and different permissions.

---

## The two timeouts

**Dispatch timeout: 5 minutes.** From the moment a task is handed to an agent, the agent has 5 minutes to begin producing. A skill whose first act is to ask a question and wait consumes that window doing nothing and the dispatch is abandoned.

**Run timeout: 2.5 hours.** A single task run is killed at 2.5 hours regardless of progress. Partial work is lost unless the skill already sent it somewhere per `lib/output-contract.md`.

**This is why an interactive skill must never be scheduled as an autopilot.** Not "is discouraged from." Must never. An interactive skill opens with a gate, per Pattern A in `lib/dispatch.md`. Fired headless, the gate has nobody to type the word. The skill waits, the 5 minute window closes, the task is abandoned, and nothing is logged anywhere the client will see. It does not fail loudly; it evaporates. The client's assumption that their weekly review is running stays wrong for a month.

The 2.5 hour ceiling matters differently: it is the budget for a legitimate long run, and it is what an accidental recursion loop will consume before anything reports back. See the recursion warning in `lib/dispatch.md`.

---

## Which skills are interactive

These require a person. They ask questions, they gate on typed words, they must never be scheduled.

| Skill | Why it needs a person |
|---|---|
| `provision` | Creates real records with real identifiers; needs confirmation before writing |
| `context` | Stage 2 router, gates on a typed word |
| `connect` | Stage 3 router, gates on a typed word |
| `equip` | Stage 4 router, gates on a typed word |
| `operate` | Stage 5 router, gates on a typed word |
| `staff` | Stage 6 router, enforces an order across four workers |
| `onboard` | A long interview across nine files |
| `scaffold`, init and map modes | Creates and moves structure; needs approval |
| `add-skill` | Builds a new skill from a spec the client shapes |
| `browse-connectors` | Recommends, then walks through turning things on |
| `browse-skills` | Recommends, then walks through installing |
| `optimize` | Diagnoses slowness, proposes changes to settings |
| `level-up` | Prescribes one move and offers to start it |
| `onboard-daily-brief` | Project installer, a multi-question setup |
| `onboard-file-organization` | Project installer, a multi-question setup |
| `wf-map` and the interview stages of the workforce skills | Extracts the org picture through conversation |

Every stage router is on this list by definition, per `lib/stage-router.md`. A router that fires headless has nobody to type the word.

---

## Which skills are headless capable

These can fire on a schedule. They still run interactively too; the headless path is the weaker one.

| Skill | Headless behavior |
|---|---|
| `morning-brief` | Builds the brief, saves it, logs, stops. Drafts go to Drafts, never sent |
| `audit` | Scores, saves the audit, logs the score, offers nothing |
| `scaffold`, audit mode | Reports drift to a file. Does not fix anything |
| `tidy-downloads`, plan-only | Produces the move plan. Moves nothing |
| `voice-writer`, draft mode | Produces a draft to a file or to Drafts. Sends nothing |
| `wf-job-description` | Generates the description from `brain/` and files it |
| `wf-agent-build` | Generates the agent instructions and files them |
| `wf-validate` | Checks a built agent against its description, reports pass or fail |
| The daily watchdog | Reads failed runs and orphaned deliverables, reports |

Three skills are on neither list. `brand` runs inside `provision` and inherits its interactive mode. `brief-source-comms` is a helper and inherits whatever mode its parent is in, per Pattern B in `lib/dispatch.md`. `wf-roster` is a read-only report and is safe in either mode, but has no reason to be scheduled on its own.

---

## `tune-up` is the hybrid

`tune-up` is the one skill that splits across the line, and it is worth understanding why rather than copying the pattern casually.

**Gates 1 and 2, the pulse and the score, run headless.** Reading the last seven days of memory and computing a 4 Cs score needs no input. It can fire Friday morning, write the score, and be waiting when the client sits down.

**Gates 3, 4 and 5, propose, execute and log, are interactive.** Gate 3 proposes exactly one change. Gate 4 makes it. Gate 5 records it. Every one of those is a change to the client's system and every one is gated on a typed word: **go**, **skip**, **approve**, **rollback**.

So the scheduled half produces a score and stops. It does not propose. It does not carry momentum into Gate 3 because "the client will probably say yes." When the client returns and says continue, the loop resumes at Gate 3 with the score already computed.

The split is safe only because Gates 1 and 2 write nothing except a score record. The moment a headless phase would change something the client did not approve, it stops being a hybrid and becomes an autopilot with no gate.

---

## Autopilots have no approval gate

A Multica autopilot task runs with no human in the loop at any point. There is no gate to insert. This has a direct consequence:

**Always create autopilot tasks in `create_issue` mode. Never `run_only`.**

`create_issue` puts a record on the board before the work runs. The task exists, it is visible, its output lands as a comment with a link, and a human can look at it afterward. `run_only` executes and leaves nothing behind except whatever the skill happened to send somewhere. If the skill's send failed, there is no evidence the task ever ran.

The approval that an interactive skill gets before acting is replaced, in headless mode, by review after the fact. That review only exists if there is an issue to review. This is also why `intake_deliverables` rows are written with `approved = false`, per `lib/output-contract.md`: the file exists and is linked, and nothing treats it as publishable until a person flips the flag.

---

## Autopilot tasks do not retry and do not notify

Two facts about the platform that shape every headless skill:

**No retry.** A task that fails is finished. There is no backoff, no second attempt, no queue it falls back into. A transient tool timeout at 6:02am means no brief that day.

**No notification.** Nothing tells anyone. Not the client, not the operator. A failed run looks exactly like a run that never was scheduled.

Together these mean a scheduled task can stop working and stay broken indefinitely while everyone assumes it is fine. That is the failure this system is most exposed to, because it is silent by construction.

**Hence the watchdog.** One daily headless task reads the failed runs from the last 24 hours and the deliverable rows with `status = 'orphaned'`, and reports both. It is the only thing standing between a broken schedule and a month of nobody noticing. It is also why C4 in `reference/4-cs-framework.md` caps at 8 when nothing is watching for misses: a schedule without a watchdog is not cadence, it is optimism.

---

## Headless must be strictly weaker than interactive

**A skill running headless may do a subset of what it does interactively. Never more, and never something different.**

This is the load-bearing rule of this file. It is tempting to reason the other way: nobody is watching, so the skill could handle more on its own. That reasoning is exactly backwards. Nobody is watching, so nothing can be corrected.

The headless contract, in four words: **do not ask, do not send.** Then: **save, log, stop.**

| In headless mode | Rule |
|---|---|
| Asking | Never. No questions, no gates, no typed words, no "if unsure, check with the client." Take the documented default and note which default you took. |
| Sending | Never. No email sent, no message posted, no external write that reaches another human. Drafts are fine. Drafts are the point. |
| Saving | Always. Per `lib/output-contract.md`: resolve, name, upload, record the row, report the link. A headless run that produced nothing durable produced nothing. |
| Logging | Always. One entry to `brain/memory.md`, then the archive check per `lib/archive-rule.md`. |
| Stopping | Always. Do not offer a next step to nobody. Do not schedule follow up work. End. |

Two more that follow from the same principle:

- **Do not repair.** If a headless skill finds a broken configuration, it reports it. It does not fix it. `scaffold` audit mode is the model: it names the drift and stops. Repair is interactive because repair is a change.
- **Do not decide something new.** If the situation is not covered by a documented default, stop and record what was missing. Improvising a policy at 6am with no witness is how a system develops rules nobody agreed to.

---

## The branch condition

Every dual-mode skill needs one line that decides which path it is on. That line is:

> **Did this run fire on a schedule?**

If yes, headless. If no, interactive. That is the whole test, and it is answerable from the task context, which records how the run was triggered.

**Never branch on a wall-clock timeout.** Never write "wait 30 seconds; if the client has not replied, assume they are away and continue on the headless path." Never write "if no response within a reasonable time." These instructions cannot be followed.

**A language model cannot implement a timeout.** It has no clock it can consult mid-generation, no way to pause and resume, and no mechanism to observe the absence of a reply as an event. Told to wait 30 seconds, it will do one of two things, and both are bugs: it will hallucinate that the time elapsed and continue immediately, which turns an interactive skill into an unapproved autopilot, or it will genuinely stop and wait for input that will never come, which burns the 5 minute dispatch window and evaporates the task.

The reference implementation contained exactly this instruction, in the tune-up edge cases: wait 30 seconds at Gate 1, and if the client does not respond, save and stop. It reads as reasonable and it is unimplementable. It is replaced by the trigger check.

So:

- Branch on **how the run started**, which is a fact in the context.
- Never branch on **how much time has passed**, which is not observable.
- If a skill genuinely needs to know whether someone is present, the answer is that it needs two documented paths and a trigger check, not a clock.
