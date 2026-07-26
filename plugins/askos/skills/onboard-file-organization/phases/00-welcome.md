# Phase 0: Welcome

**Goal:** Set expectations, verify the prerequisites, scaffold the project folder, create the state file.

**Time:** about 5 minutes here, then 15 for Phase 1.

---

## What to say

On the first run of `/onboard-file-organization`:

> "Your Downloads folder is a mess. We are going to fix that without deleting a single file.
>
> Five phases, about 90 minutes. By the end you will have a cleanup you can run on command, which reads your folder, proposes a sort and rename plan, waits for you to approve it, and executes only the rows you approved. Plus a weekly schedule that writes the plan for you, and still waits.
>
> Three rules baked in from the start:
>
> 1. Claude never deletes a file. If something looks like a duplicate, it moves to a `_review/` folder and you decide.
> 2. Claude only touches folders you explicitly allow. Everything else on your machine is off-limits, permanently.
> 3. Every move appears in a plan you read before you approve it. There is no just-go-do-it mode.
>
> Pause-friendly. Every phase ends at a clean break.
>
> Want to see a filled-in `safe-zones.md` before we build yours? That is the file we write in Phase 1, and seeing one makes the questions land faster. Type **sample**, or **go** to jump in."

## On **sample**

Read `samples/safe-zones-sample.md` if it is present in the install and display it in full. If it is not present, say so in one line rather than improvising a fake one, and move on.

> "That is the shape of the file we build in Phase 1. Yours will carry your real paths. Type **go** when ready."

## On **go**

Run the sequence below in order.

---

## Step 1: verify the askOS install is complete

Read `_askos/state.md` and confirm `install_complete: true`.

If false, stop:

> "The askOS install is not finished. This project needs your `brain/` files and the workspace structure the earlier stages create. Stages still open: [list]. Run `/operate` to see where you are."

## Step 2: verify `tidy-downloads` is installed

Confirm `skills/tidy-downloads/SKILL.md` exists in the plugin install.

If it is missing:

> "`tidy-downloads` is not in your plugin install, which means the install is partial. Reinstall askOS and run `/onboard-file-organization` again. Your `brain/`, `projects/`, `outputs/`, and `_askos/` folders survive a reinstall untouched."

Stop until it is there. This installer configures that skill; it does not build one.

## Step 3: scaffold the project folder

Create, if missing, asking before each write:

- `projects/file-organization/`
- `projects/file-organization/plans/`, where every tidy plan is written
- `projects/file-organization/reviews/`, where the monthly audit reports land

## Step 4: create the memory log

Write `projects/file-organization/memory.md` from this skill's `templates/memory.template.md`. Replace the timestamp placeholder with the current ISO timestamp. The first entry reads:

> File organization install started. Phase 0 complete. No tidy run yet.

This file is the audit trail from here on. Every plan, every receipt, every rejection, every scheduled run lands in it, and nothing is ever removed from it.

## Step 5: create the state file

Copy `templates/state/state-file-organization.template.md` from the plugin into the workspace as `_askos/state-file-organization.md`. Set:

- `started` and `last_session` to the current ISO timestamp
- `active_company` to the entity code resolved in the parent skill's Step 1
- `next_phase: 1`
- stage `"0"` status to `complete`

## Step 6: preview Phase 1

> "Phase 0 done. Project folder created, state file saved.
>
> Phase 1 next: five short sections of questions that build your `safe-zones.md`, the file naming which folders I may organize and which I must never touch. About 15 minutes. The quality of that file is the entire difference between a useful cleanup and a story you tell people as a warning.
>
> Type **continue** when ready."

---

## Verification

Do not advance until all of these are true:

- [ ] `install_complete: true` in `_askos/state.md`
- [ ] `skills/tidy-downloads/SKILL.md` exists in the plugin install
- [ ] `projects/file-organization/` exists
- [ ] `projects/file-organization/plans/` and `projects/file-organization/reviews/` exist
- [ ] `projects/file-organization/memory.md` exists with the opening entry
- [ ] `_askos/state-file-organization.md` exists, `next_phase: 1`, `active_company` matching `_askos/state.md`

If any check fails, resolve it before advancing.

On **continue**, load `phases/01-declare-safe-zones.md`.
