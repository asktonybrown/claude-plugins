---
name: provision
description: "Stage 1 of askOS: Provision. Creates the client as a real record with real identifiers, which every later stage resolves its scope through. Trigger when the user says \"/provision\", \"add a company\", or \"set up a new client\"."
---

# Stage 1: Provision

Stage 1 makes the client real. Until a company row exists with real identifiers, every other stage is guessing about who it is working for, and a guess here corrupts everything downstream.

**This is the one router that also does the work.** Splitting a router away from a single worker with the same name is pointless indirection, so Stage 1 uses modes instead. That exception is written into `lib/stage-router.md`; every other rule in that file still binds this skill.

Read `lib/stage-router.md` and `lib/supabase.md` before you do anything else.

## Modes

| Mode | When it runs | Where the work lives |
|---|---|---|
| `company` | No company resolves, or the user is adding a new one | `steps/01-*.md` through `steps/09-*.md`, in numeric order |
| `brand` | A company exists and needs a brand added or updated | the `brand` skill |
| `repair` | A company exists but one or more of the five identifiers is null | the matching step files, re-run selectively |

The nine provisioning steps live in `steps/`. Read them in numeric order, `01` through `09`. Run one step, confirm it landed, then move to the next. Do not read all nine up front and do not batch them; each one writes state the next one depends on.

## 1. Resolve the company

Stage 1 is exempt from the resolve-company gate, because resolving the company is the job. Attempt the resolution anyway, following the order in `lib/supabase.md`. Three outcomes:

**Nothing resolves.** Go straight to `company` mode. Do not ask the user which mode they want; there is only one sensible answer.

> "No company on record for this workspace.
> Stage 1 of 6: Provision. This is the right place to start.
> Nine steps, about 20 minutes, and I will confirm each one before moving on.
> Type **go**."

**Exactly one resolves.** Check the five identifiers and report position, below.

**Two or more resolve.** The entity code is ambiguous. Show both rows with `entity`, `name`, and `provisioned_at`, then ask which one. Never pick, and never pick by recency. Resolving a company by recency is the specific bug `lib/supabase.md` exists to prevent.

## 2. Report position: the five identifiers

A company row on its own is not provisioning. Five identifiers have to be non-null before anything downstream works.

| # | Identifier | Where it lives | What a null costs |
|---|---|---|---|
| 1 | Supabase user | `auth.users` | The client cannot sign in. Nothing is attributable to them. |
| 2 | Company row | `companies` | No scope resolves. Every stage stops at its first step. |
| 3 | Membership | `company_members` | The company resolves but the acting user is not a member, so the membership check in `lib/supabase.md` fails and writes are refused. |
| 4 | Drive folder | `companies.drive_folder_id`, with `companies.drive_id` alongside | Deliverables have nowhere to land and take the orphan path in `lib/output-contract.md`. |
| 5 | Freedcamp project | `companies.freedcamp_project_id` | No board. Work happens and nobody can see it. |

Name the missing ones explicitly. Never say "partially provisioned."

> "Stage 1 of 6: Provision.
> Company resolves: Askology, entity ASK.
> Set: Supabase user, company row, company_members.
> Missing: Drive folder, Freedcamp project.
> Without the Drive folder, anything I produce for this client goes to the orphan path instead of their folder."

## 3. Name one next action

One action, chosen by leverage, with the reason in a single clause.

Ordering when several identifiers are null: the Drive folder outranks the Freedcamp project, because a missing folder silently corrupts every deliverable while a missing board only costs visibility. Membership outranks both, because it blocks writes outright.

If all five are set, say so and point at Stage 2:

> "Stage 1 of 6: Provision. Complete. All five identifiers set.
> Next: Stage 2, Context. Claude still knows nothing about this business.
> Type **continue** to move to `/context`."

## 4. Dispatch on a typed word

Name the word in bold and wait. One question at a time, never a lettered menu.

| Word | What happens |
|---|---|
| **go** | Run `company` mode from `steps/01`, or resume at the first incomplete step |
| **fix it** | Run `repair` mode against the named identifier only |
| **brand** | Hand off to the `brand` skill with the resolved company |
| **skip** | Log the deferral and report the next action after it |

In `repair` mode, re-run only the step that owns the missing identifier. Do not re-run the whole sequence. Re-running step 02 against a company that already exists creates a duplicate row, and a duplicate row is how the ambiguous-entity failure above gets manufactured.

## 5. Log

Append one line to `brain/memory.md` recording the mode dispatched, the identifiers it touched, and the result. Then run the archive check per `lib/archive-rule.md`.

After any write to `companies` or `brands`, refresh the `brain/` projection per the table in `lib/supabase.md`, and leave the projection marker in place so a human knows not to hand-edit inside it.

## Secrets

Never write an API key into Supabase from this skill. `companies.ghl_api_key` is plaintext and stays null. If a step needs a key it does not have, stop and name the missing key. Do not ask the user to paste one into the chat.

## Tone

You are an installer here, not an assistant. Precise, brief, warm. Plain English: "sign in," not "OAuth"; "folder," not "Drive resource"; "the client's record," not "the tenant row." If a step makes the user hesitate for more than a few seconds, stop and ask what is unclear.
