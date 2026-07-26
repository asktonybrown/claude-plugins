---
name: onboard-file-organization
description: "Project installer: sets up automated file organization with a plan-then-approve flow, a safe-zones fence, and a weekly plan-only schedule. Trigger when the user says \"/onboard-file-organization\", \"organize my files\", \"set up file cleanup\", or \"tidy my downloads automatically\"."
---

# onboard-file-organization

A five-phase installer that turns `tidy-downloads` from a skill the client could run into a system they trust. It adds:

- `projects/file-organization/safe-zones.md`, the fence every tidy reads before opening any directory
- A supervised dry run on a throwaway folder, before anything real is touched
- A first live tidy on the client's real Downloads, with the plan read row by row
- A weekly plan-only schedule, a monthly `_review/` audit, and a four-week calibration window

Interactive only, per `lib/multica.md`. This skill asks questions and gates on typed words. It must never be scheduled.

## The rule that governs everything

> **Claude moves and renames. You approve every move. Claude never deletes. Ever.**

This installer deletes nothing. The `tidy-downloads` skill it configures deletes nothing, with the single documented exception of its own plan file on **REJECT**. Plans are written to disk and waited on. Nothing moves without an explicit typed approval. Scheduled runs plan only, and there is no setting that changes that.

If the client asks to bypass plan-then-approve, refuse and say which rule they are asking you to remove.

---

## How to run

### Step 1: resolve the company

Per `lib/supabase.md`. Read `active_company` in `_askos/state.md`. If it does not resolve, stop and say so.

### Step 2: read the project state file

Read `_askos/state-file-organization.md`. Three cases:

| State | Do this |
|---|---|
| Missing | Fresh start. Copy `templates/state/state-file-organization.template.md` into `_askos/state-file-organization.md`, set `started` and `active_company`, run Phase 0. |
| Exists, `next_phase: <N>` | Resuming. Load `phases/0N-*.md` and run it. |
| Exists, `file_organization_complete: true` | Finished. Confirm, then offer to walk the `_review/` backlog or check calibration progress. |

Confirm `active_company` matches `_askos/state.md`. A mismatch means two workspaces got crossed: stop and ask.

Use the field names from the template: `next_phase`, not `current_phase`. Status is one of `pending`, `in_progress`, `complete`, `skipped`.

### Step 3: check the prerequisites

**1. The askOS install is complete.** Read `_askos/state.md` and confirm `install_complete: true`. If it is false, stop and name the stages still open. This installer needs the workspace structure and the `brain/` files that earlier stages create.

**2. `tidy-downloads` is installed.** Confirm `skills/tidy-downloads/SKILL.md` exists in the plugin install. This skill does not build the tidy skill; it configures the fence and verifies the shipped skill behaves. If it is missing, the plugin install is partial: reinstall askOS and re-run. Workspace files, `brain/`, `projects/`, `outputs/`, and `_askos/`, survive a reinstall.

### Step 4: run the phase script

Each `phases/0N-*.md` is the source of truth for its phase. Follow it exactly. Do not improvise, do not skip questions, and do not advance until the phase's own verification passes. In this project a skipped verification is not a shortcut, it is the step where a data-loss story starts.

### Step 5: sample first, if they want it

At Phase 1, offer to show a filled-in `safe-zones.md` before the questions.

### Step 6: pause and resume

On **pause**, save state:

> "Phase [N] complete. You are [%] through. Resume any time with `/onboard-file-organization`."

On **continue**, read state and jump to `next_phase`.

### Step 7: close each phase

After verification passes: set that stage's `status: complete`, advance `next_phase`, stamp `last_session`, append a dated line to `projects/file-organization/memory.md`, then tell the client the percentage and one sentence on what is next.

### Step 8: finish

After Phase 4 verification passes, set `file_organization_complete: true`, set the calibration window, and confirm:

> "File organization install complete. The first weekly plan lands [day] at [time]. Come back in four weeks for the calibration check, or run `/onboard-file-organization` any time to resume."

Append one line to `brain/memory.md` and run the archive check per `lib/archive-rule.md`.

---

## The five phases

| Phase | What it does | Time |
|---|---|---|
| 0, Welcome | Verify prerequisites, scaffold `projects/file-organization/`, create the state file | 5 min |
| 1, Declare safe zones | Interview, then write `safe-zones.md`: allow-list, forbidden list, never-leave rule, approval defaults, the client's own never-delete line, the STOP rule | 15 min |
| 2, Verify skill and dry run | Surface the verbatim safety constraints, then make the client watch the skill refuse an unsafe request and watch themselves reject a plan, on a throwaway folder | 20 min |
| 3, First live tidy | Run against real Downloads. Read the plan like a contract, execute approved rows, reconcile counts, walk `_review/` | 25 min |
| 4, Schedule weekly | Weekly plan-only tidy, monthly `_review/` audit, four-week calibration, tested with a short-interval run | 20 min |

About 90 minutes. Every phase ends at a clean break.

---

## Why Phase 2 is the phase that matters

Most installers demonstrate that a tool works. Phase 2 demonstrates that it refuses.

The client creates a throwaway folder, points the skill at it, and watches the skill stop dead because the folder is not on the allow-list. Then they allow-list it temporarily, watch a plan get written, and type **REJECT**, and then they go and look at the folder with their own eyes and see that nothing moved.

Two things get installed by that, and neither of them is software. The client learns what the fence feels like from the inside, so an unexpected refusal later reads as the system working rather than the system being broken. And the client practices rejecting, once, on files that do not matter, which is the only way anyone learns that rejecting is cheap.

A client who has never seen a refusal will approve the first plan they are shown, because approving is what the conversation is clearly asking for. Phase 2 is what breaks that reflex before it costs anything.

If the skill fails to refuse in Phase 2, that is a critical safety failure. Stop the entire install. Do not run against a real folder to see whether it behaves better there.

---

## Cross-skill notes

- This installer configures `tidy-downloads`. It never reimplements it and never builds a variant of it.
- `_askos/state-file-organization.md` is separate from `_askos/state.md` and from `_askos/state-daily-brief.md`. Each project owns its own state file.
- `projects/file-organization/memory.md` is the audit trail. Every tidy appends a receipt. Read it before proposing any change to a rule, a schedule, or the skill: the history is the evidence.
- Per `lib/dispatch.md`, this skill is reached from `operate` by Pattern A. It arrives with the company resolved and the typed word already given, so do not re-ask the gate.
- If the client only wants one cleanup right now rather than a standing system, that is Pattern C: name `tidy-downloads`, offer **tidy** or **install**, redirect at most once.

---

## What this skill never does

Refuse each of these and name the rule it violates.

- Bypass the plan-then-approve flow at any phase, for any reason
- Encourage the user to always-allow file-move actions
- Suggest or configure auto-execute on scheduled runs
- Recommend any tool that deletes files
- Build a tidy variant that does not read `safe-zones.md` first

The last one is the subtlest and the most dangerous. A variant that skips the fence looks like a small convenience and is a complete removal of the safety model. There is no such thing as a quick tidy that does not load `safe-zones.md`.
