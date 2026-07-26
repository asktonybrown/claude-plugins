# askOS

The AI business operating system. Six stages, 27 skills.

It provisions a client as a real record, teaches Claude the business, connects the tools, runs the daily and weekly work, and staffs the business with measurable AI employees.

Version 0.1.0. Built by Funnelista.

---

## The six stages

Every skill belongs to a stage, and each stage has one router that reports where you are and dispatches the work. Full detail in `reference/stages.md`.

| # | Stage | Router | Establishes |
|---|---|---|---|
| 1 | Provision | `/provision` | The client exists with real identifiers |
| 2 | Context | `/context` | Claude knows the business |
| 3 | Connect | `/connect` | Claude can reach the tools |
| 4 | Equip | `/equip` | Claude can do things beyond conversation |
| 5 | Operate | `/operate` | The system runs without being asked |
| 6 | Staff | `/staff` | AI employees own measurable outcomes |

Three skills sit outside the stages because they measure across all of them: `/audit` scores the system, `/level-up` prescribes the next move, `/tune-up` runs the weekly improvement loop.

**A client can stop after Stage 5 and have a complete working system.** Many should, for the first month.

---

## Install

1. Install the plugin.
2. Apply `migrations/001-provision.sql` to your Supabase project. Stage 1 depends on it; `provision` will stop and say so if it has not been applied.
3. Turn on Skill Creator in Settings, or `add-skill` stops at its pre-flight check.
4. Run `/provision` to create the first client.
5. Run `/context` and work through onboarding.

Full install and handoff guidance is in the admin half of the user guide.

---

## Two rules that explain most of the design

**Supabase is the source of truth; `brain/` is a projection.** `companies` and `brands` hold anything multi-tenant. The nine markdown files under `brain/` are a materialized view of the active company, so 27 skills can read context without 27 skills needing database access. Flow is one direction: Supabase writes down into `brain/`, never the reverse. Only `provision`, `brand`, and `scaffold` write back up. See `lib/supabase.md`.

**A file persists only because a skill explicitly sent it somewhere.** A headless agent writes into a throwaway per-task directory that nothing reads again. Every skill that can run unattended ends with the same five-step closing sequence: resolve the Drive folder, name the file, upload, record it as a deliverable marked not approved, post the link. If no folder resolves, the file attaches to the issue and is flagged as orphaned rather than lost. See `lib/output-contract.md`.

---

## Layout

```
.claude-plugin/plugin.json   name, version, stage map, skill list
lib/                         shared contracts every skill references
  stage-router.md            what a stage router does
  supabase.md                company resolution and brain projection
  output-contract.md         the five-step closing sequence
  dispatch.md                the one cross-skill invocation contract
  multica.md                 headless vs interactive behavior
  archive-rule.md            memory rotation
  installer-loop.md          shared installer scaffolding
reference/                   canonical frameworks, single copy each
  stages.md  4-cs-framework.md  7-buckets.md
  anti-ai-kill-list.md  ai-dna-genes.md
templates/                   blank scaffolds, ~~placeholder syntax
samples/                     filled exemplars, {{PLACEHOLDER}} syntax
migrations/                  SQL, applied in order
skills/<name>/SKILL.md       27 skills, some with phases/ steps/ modes/
```

`reference/` holds one canonical copy of each framework. No skill inlines a rubric. That is deliberate: the predecessor plugin carried five drifted copies of its scoring framework and they disagreed with each other.

---

## Conventions

- **Frontmatter is two fields**, `name` and `description`, nothing else.
- **Typed approval gates, not menus.** Every gate names its literal word in bold, then waits. `go`, `skip`, `continue`, `pause`, `approve`, `rollback`, `APPROVE ALL`, `REJECT`, `EDIT`, `STOP`.
- **Never delete.** Anything uncertain moves to `_review/`.
- **Never send to a client without review.** Drafting skills draft; a human sends.
- **Snapshot before mutate**, with a matching rollback path.
- **Privileged configuration is manual.** Skills walk the user through clicking; they never connect or authorize on someone's behalf.
- **Scheduled runs are strictly weaker than interactive ones.** Do not ask, do not send, save, log, stop.
- **No em dashes** in any user-facing text. Commas, colons, semicolons.

---

## Safety notes for whoever installs this

- The entity-tree drive root goes on the **forbidden** list in `safe-zones.md`, never the allow list. It holds contracts and invoices.
- Never write an API key into `companies.ghl_api_key` or an agent's environment variables. Both are plaintext.
- Autopilots have no approval gate. Always use create-issue mode, never run-only.
- A personal access token carries full authority across every workspace. Never hand one to a client.
