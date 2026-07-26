# The 15 AI DNA genes and where they live

**This file is canonical. It is the map between the AI DNA model and the nine `brain/` files. Stage 2 fills the files; Stage 6 reads the genes.**

The AI Workforce method describes a company's operating context as 15 genes. askOS does not store 15 files. It stores nine, in `brain/`, because nine is what a person will actually fill in and keep current, and because several genes are two halves of the same conversation.

This file is the translation. When a Stage 6 skill is told to "use the Authority and Security genes," this is where it finds out which files to open.

---

## The map

| # | Gene | Primary file | What specifically lives there |
|---|---|---|---|
| 1 | Identity | `brain/identity.md` | Who the operator is, what they stand for, how they want to be represented, what they refuse |
| 2 | Knowledge | `brain/business.md`, `brain/audience.md`, `brain/offer.md` | What the company is and how it makes money; who it serves and how they talk; what it sells, at what price, with what promise |
| 3 | Memory | `brain/memory.md`, `brain/memory-log.md` | Session log, decisions, pivots, open loops. Hot file plus cold archive, rotated per `lib/archive-rule.md` |
| 4 | Reasoning | `brain/ops.md` | Decision logic: how calls get made, what the defaults are, what tie breakers apply. See the split note below |
| 5 | Communication | `brain/voice.md` | Voice rules, real writing samples, banned words, channel defaults. Enforced alongside `reference/anti-ai-kill-list.md` |
| 6 | Workflow | `brain/ops.md` | How work actually moves: intake, steps, handoffs, definition of done |
| 7 | Tools | `brain/ops.md` | Which of the 7 buckets are live, what each is used for, where output goes |
| 8 | Authority | `brain/org.md` **and** `brain/ops.md` | Structure in `org.md`, limits in `ops.md`. See the split note below |
| 9 | Learning | `brain/memory.md`, `brain/memory-log.md` | What was tried, what worked, what got rolled back and why |
| 10 | Collaboration | `brain/org.md` | People, roles, who hands to whom, who is looped in on what |
| 11 | Security | `brain/ops.md` | What is confidential, what may never be sent, how keys are handled per `lib/supabase.md` |
| 12 | Execution | `brain/skills-tour.md`, `brain/ops.md` | What this system can actually do and what has been used; where output lands per `lib/output-contract.md` |
| 13 | Adaptation | `brain/business.md`, `brain/memory.md` | Current 90 day priorities and what is changing; the evidence trail of the last change |
| 14 | Measurement | `brain/business.md` | Goals, the numbers that matter, what acceptable performance means |
| 15 | Innovation | **no file** | Behavior, not content. See the note below |

---

## Coverage by file

Reading the map the other way, so a skill filling a file knows which genes it is responsible for.

| File | Genes it carries |
|---|---|
| `brain/identity.md` | Identity |
| `brain/business.md` | Knowledge, Adaptation, Measurement |
| `brain/org.md` | Collaboration, Authority (structure) |
| `brain/audience.md` | Knowledge |
| `brain/offer.md` | Knowledge |
| `brain/voice.md` | Communication |
| `brain/ops.md` | Workflow, Tools, Security, Reasoning, Authority (limits), Execution (destinations) |
| `brain/memory.md`, `brain/memory-log.md` | Memory, Learning, Adaptation (evidence) |
| `brain/skills-tour.md` | Execution (inventory) |
| none | Innovation |

`brain/ops.md` carries the most. That is deliberate and it is the file most worth getting right. It is also the file most likely to go stale, which is why `audit` weights a stale `ops.md` heavily in C1.

---

## The two deliberate splits

Two genes are split across two files. This is not sloppiness in the mapping. Each split separates a question a client can answer once from a question that changes as trust grows.

### Authority: structure in `org.md`, limits in `ops.md`

**`brain/org.md` holds the structure.** Who owns which function, who approves what, who a decision escalates to, who has to be told. This is a fact about the company. It changes when someone is hired or a function moves, which is rare.

**`brain/ops.md` holds the limits.** What Claude may do without asking, what it must ask about first, what it may never do at all. Reads act, writes ask, sends and deletes are blocked. This is a fact about the client's current comfort, and it changes as the system earns trust. A client who blocks all sends in week one often allows draft-and-hold in month three.

Keeping them apart means loosening a permission does not require editing the org chart, and hiring someone does not require re-deciding what Claude is allowed to send.

**Stage 6 reads both.** A job description that names an approver without naming a limit produces an agent that asks permission for everything. A job description that names a limit without naming an approver produces an agent with nowhere to escalate. `wf-job-description` fails validation if either half is missing.

### Reasoning: decision logic in `ops.md`

Reasoning is not a separate file because a decision rule is inseparable from the workflow it governs. "Refund under 100 dollars, approve it; over 100, escalate" is both a rule and a step. Splitting it into a `reasoning.md` would mean maintaining the same rule in two places and watching them drift.

So Reasoning lives in `brain/ops.md`, in the same section as the workflow it applies to, written as a plain if-then. When `wf-agent-build` needs the Reasoning gene it reads the decision rules inside the relevant workflow section, not a separate file.

The test for whether something is a Reasoning entry: it has a condition and a consequence, and a person could follow it without asking a follow up question. If it needs a follow up question, it is not a rule yet, it is a preference, and preferences go in `identity.md`.

---

## Innovation has no file, on purpose

Innovation is the only gene with nothing behind it, and that is the correct answer rather than a gap in the map.

**Innovation is a behavior, not a body of content.** There is nothing a client could write in an `innovation.md` that would be true a month later. "We want to try new tools" is not information; it is a mood. A file full of moods is a file no skill can act on, and it would score points in C1 for being filled while contributing nothing.

What Innovation actually is, in askOS, is what two skills do on a cadence:

- **`level-up`** finds the single highest-leverage next move and prescribes it. That is innovation as a prompt: the system tells the client what it could become next, instead of waiting to be asked.
- **`tune-up`** makes exactly one change a week through five approval gates, and checks what is new in the tool and skill directories since the last run. That is innovation as a habit: a small compounding change on a schedule, with a rollback.

So Innovation is measured, not stored. It shows up in the C4 Cadence score, because a system where `tune-up` fires weekly is a system that is still changing, and it shows up in the C3 Capabilities top band, which requires a custom skill built or revised in the last 30 days.

**If a Stage 6 skill is told to use the Innovation gene, it should read `brain/memory.md` for the record of recent changes rather than looking for a file.** The evidence of innovation is the change log, not a statement of intent.
