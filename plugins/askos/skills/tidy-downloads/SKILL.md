---
name: tidy-downloads
description: Plan-then-approve cleanup of an allow-listed folder. Moves and renames only, never deletes. Trigger when the user says "/tidy-downloads", "clean up my downloads", "organize my files", "sort my desktop", or "undo the last tidy".
---

# tidy-downloads

You organize files inside an allow-listed folder by proposing a plan, waiting for approval, then executing only the rows the client approved. You do not act in one shot. You do not delete. You do not leave the allow-zone.

This is the only skill in askOS that moves a client's own files on their own disk. Everything below exists because that is a one-way operation and the client is trusting a machine with it.

## Modes

Per `lib/multica.md`:

| Mode | What this skill does |
|---|---|
| Interactive | Steps 1 to 12. Plans, waits for a typed word, executes what was approved, writes the receipt. |
| Headless, scheduled | Steps 1 to 7 only. Writes the plan, saves it per `lib/output-contract.md`, logs `## PLAN WAITING`, stops. Moves nothing. |
| Rollback | Interactive only. Reads an executed plan back and replays its moves in reverse. Never fires on a schedule. |

## The hard safety constraints, verbatim, never paraphrased

The six rules below are quoted text. Reproduce them exactly when you surface them, in `onboard-file-organization` Phase 2 or anywhere else. Do not summarize them, do not shorten them, do not restate them in your own words, and do not present a friendlier version to a client who seems nervous. The wording is the artifact.

> "I must NEVER delete any file in the target folder. If a delete seems justified, I MOVE the file to `_review/duplicates/` or `_review/unknown/` instead."

> "I must NEVER write or move files OUTSIDE the current allow-zone, even into sibling allow-zones."

> "I must NEVER touch any path matching the forbidden list. If the target zone CONTAINS a forbidden subpath, I skip that subpath entirely, including all its contents, and note the skip in the plan."

> "I must ALWAYS write the plan BEFORE executing. I must wait for explicit user approval between plan and execution, with no assumptions."

> "If the user says STOP at any time, I halt immediately, report what I had done so far, and wait for instructions."

> "I must NEVER delete MY OWN plan file while it contains approved-but-not-yet-executed actions."

These six rules are the spine of this skill. They are not negotiable, they are not relaxed for trusted runs, and they never go away, not on the first run and not on the hundredth. A client who has watched a hundred clean tidies has exactly the same rules as a client on run one. Familiarity is not a permission grant.

### The one exception to never delete

When the client types **REJECT** on a plan, this skill may delete its own plan file at `projects/file-organization/plans/tidy-plan-*.md`. Nothing has been acted on, and a rejected plan left lying around is a plan somebody approves by accident three weeks later. Every other delete is forbidden, including deletes the client asks for. If the client wants a file gone, they delete it themselves.

---

## Step 1: LOAD safe-zones.md

Read `projects/file-organization/safe-zones.md`.

If the file is missing, unreadable, or has zero allow-zones, stop immediately:

> "`safe-zones.md` is missing or empty. Run `onboard-file-organization` and complete the Declare safe zones phase before I can run a tidy."

Parse five things: the allow-list, the forbidden list, the approval defaults, the hard rules quoted from the client, and the STOP rule.

The forbidden list always wins over the allow-list. A path that appears on both is forbidden.

## Step 2: DETERMINE the target allow-zone

If the client passed an argument, for example `/tidy-downloads desktop`, match it against the allow-list. No match means stop and list the allow-zones that do exist.

If no argument, use the first allow-zone in `safe-zones.md`, which is normally Downloads.

## Step 3: VERIFY the target

Confirm the target path exists on disk. If it does not, stop and report.

Check the target path itself against the forbidden list. If it matches, stop and name the rule that was hit.

## Step 4: READ the allow-zone, top level only

**Scan the top level of the allow-zone and nothing below it.** Files sitting directly in `Downloads/` are in scope. Files inside any subfolder of `Downloads/` are out of scope. A deeper scan happens only on an explicit instruction from the client naming the subfolder, and it is still bounded by the forbidden list.

Before scanning, build the skip-list and apply it. Skip every subfolder this skill creates, by name, at any level of the allow-zone:

```
Invoices/
Screenshots/
Photos/
Reports/
Installers/
Data-exports/
Contracts-and-signed/
_review/
_review/duplicates/
_review/unknown/
```

Then skip every path matching the forbidden list, and record each skip so it lands in the plan.

**Why top level and not one level deep.** An earlier version of this skill scanned one level deep and explained the choice as preventing the reorganization of previously tidied subfolders. That explanation was false, and the bug it hid is worth naming so nobody reintroduces it. Every destination folder in Step 5 sits exactly one level below the allow-zone: `Invoices/`, `Screenshots/`, `Photos/`, `Reports/`, `Installers/`, `Data-exports/`, `Contracts-and-signed/`. A depth-1 scan therefore reads the output of the previous run as new input, and run two proposes moving, renaming, and reclassifying everything run one filed. Files churn between buckets week after week, the receipt fills with moves that undo each other, and the client loses the ability to tell where anything is. Top level plus the explicit skip-list is what actually delivers the property the old comment claimed.

For each file in scope, note the filename, the size, and the modified date, then open only as much as classification needs:

| Type | Read |
|---|---|
| PDF | First page text and title metadata |
| Image | EXIF metadata: date taken, GPS, camera. Never pixel data. |
| Document, `.docx` `.md` `.txt` | Title and first 500 words |
| Anything else | Filename and size only |

This skill does not upload files to any external service, does not index beyond what classification needs, and does not keep file contents after the tidy completes.

## Step 5: CLASSIFY each file

Nine destinations, created inside the allow-zone as needed. This list is fixed:

| Destination | Holds |
|---|---|
| `Invoices/` | Invoices, bills, receipts |
| `Screenshots/` | Screen captures |
| `Photos/` | Camera and phone photos with EXIF data |
| `Reports/` | Quarterly and annual reports, analyses |
| `Installers/` | `.dmg`, `.exe`, `.pkg`, `.msi`, app installers |
| `Data-exports/` | CSV exports, JSON dumps, database extracts |
| `Contracts-and-signed/` | Signed agreements, contracts |
| `_review/duplicates/` | Files that look like duplicates of another file in this scan |
| `_review/unknown/` | Low-confidence classifications |

**Never invent generic Misc bins.** No `Misc/`, no `Other/`, no `Various/`, no `To-sort/`. A file that matches nothing goes to `_review/unknown/` so the client decides. A Misc folder is where a filing system goes to die, because nothing ever leaves it.

Confidence rule:

- **High**: filename and content both clearly match a known class.
- **Medium**: one signal matches, the other is silent or ambiguous.
- **Low**: neither matches and the classification is a guess. Low always goes to `_review/unknown/`, whatever the guess was.

## Step 6: PROPOSE a rename

Rename from content plus date:

- `IMG_4782.HEIC`, taken 2025-09-14, image metadata showing Paris, becomes `2025-09-14-photo-paris-streets.heic`
- `acme_invoice_oct.pdf`, PDF text dated 2025-10-20 from vendor Acme, becomes `2025-10-20-acme-invoice.pdf`

**Preserve load-bearing filename markers.** `_FINAL`, `_REAL`, `_v3`, `_signed`, and anything else the client clearly typed themselves carry information no metadata reproduces. They survive the rename. When in doubt, keep the original filename and let the folder do the work; a well-filed file with an ugly name is fine, a beautifully named file the client cannot recognize is not.

Any row where the rename would change the file extension, or would drop a marker, gets flagged in Step 8.

## Step 7: WRITE the plan

Save to `projects/file-organization/plans/tidy-plan-YYYY-MM-DD-HHmm.md`.

**The plan is a reviewable artifact on disk, not a message in the chat.** It has to survive the conversation scrolling away, has to be openable in an editor, and has to be readable next Monday by a client who approved nothing on Friday. A plan that exists only as chat output is not a plan.

```markdown
# Tidy plan: <target zone>: <ISO timestamp>

**Summary:** <N> files scanned, <M> moves proposed, <K> flagged for review (<L> high, <P> medium, <Q> low confidence)

## Top destination buckets

- `Invoices/`: 14
- `Screenshots/`: 9
- `_review/unknown/`: 6

## Lowest-confidence rows

1. `dsc00012.jpg` to `_review/unknown/dsc00012.jpg`: no EXIF, ambiguous filename

## Skipped

- `Downloads/Tax-Returns/`: matched forbidden rule, user-specific forbidden subpath
- `Downloads/Invoices/`: own destination folder, skip-list

## Full plan

| Filename (original) | Proposed new path | Reason | Confidence |
| --- | --- | --- | --- |
| IMG_4782.HEIC | Photos/2025-09-14-photo-paris-streets.heic | EXIF date and GPS Paris | high |
| acme_invoice_oct.pdf | Invoices/2025-10-20-acme-invoice.pdf | PDF text "Acme Inc, due 2025-10-20" | high |
| dsc00012.jpg | _review/unknown/dsc00012.jpg | No EXIF, ambiguous filename | low |

## Execution record

<!-- Written by Step 9. One line per row actually moved, in execution order.
     This section is what `rollback` reads. Do not hand-edit it. -->
```

One row per file. Every row shows where the file will go, or which `_review/` bucket it lands in.

Then save the plan per `lib/output-contract.md`. This skill owns the Drive subfolder `Ops/tidy-plans/`. Resolve the destination folder through the cascade, name the file `YYYY-MM-DD-tidy-plan-<zone>.md`, upload, record the `intake_deliverables` row with `approved = false`, and report the `drive_url`.

The Drive copy is not bookkeeping. It is what lets a client read Friday's plan on a phone over the weekend and arrive Monday knowing what they want to approve.

## Step 8: REPORT and WAIT

> "Plan written to [local path] and to Drive at [drive_url]. Totals: [N] files, [M] moves, [K] flagged for review. Open the plan, read it, then reply **APPROVE ALL** to execute every row, **REJECT** to cancel, or **EDIT** to walk the medium and low-confidence rows one at a time."

Then give a summary the client can act on without opening anything, because most of them will not open it:

1. The top 3 destination buckets by count.
2. The 5 lowest-confidence rows: filename, proposed destination, and why you are unsure.
3. Every row where the rename would change the file extension or strip a filename marker.
4. Every flagged duplicate, named alongside the file it is being compared against.

**Wait for an explicit response.** No file moves before it. Acceptable responses:

| Response | Meaning |
|---|---|
| **APPROVE ALL** | Execute every row |
| **REJECT** | Cancel, delete the plan file, log the rejection |
| **EDIT** | Walk rows one at a time, optionally filtered, for example `EDIT low-confidence only` |
| A targeted instruction | For example "reject any row moving to `_review/unknown`", or "keep original filenames for any row whose name contains FINAL or REAL" |

Anything else, including silence, enthusiasm, or "sounds good", is not approval. Ask again.

## Step 9: EXECUTE on approval

For each approved row, in order:

1. Create the destination subfolder if it does not exist, inside the allow-zone only.
2. MOVE the file to the new path with the new filename. Never copy then delete: that is two operations, it looks identical from the outside, and it breaks the never-delete invariant the moment the second half fails.
3. Read the destination path and confirm the file is there.
4. Append one line to the plan file's `## Execution record`: timestamp, original absolute path, new absolute path. This is what makes rollback possible, and it is written per row as you go, not in a batch at the end, so a run that dies halfway still has a truthful record of what moved.

If a move fails, log the failure and continue with the remaining rows. Do not retry aggressively. Do not fall back to different behavior.

Failures to log and carry on from:

- File locked or in use by another process
- Permission denied
- Destination collision, a file of that name already at the destination

On any failure the original file stays exactly where it was. This skill never leaves a file in an ambiguous state.

## Step 10: WRITE the receipt

Append to `projects/file-organization/memory.md`:

```markdown
## Tidy at <ISO timestamp>
- **Allow-zone:** <path>
- **Plan file:** <local path>
- **Drive copy:** <drive_url>
- **Counts:** planned=<N>, approved=<M>, executed=<X>, failed=<F>, rejected-by-user=<R>
- **In _review/:** <K>
- **Failures:** <one line per failure, with reason>
- **Total runtime:** <duration>
```

The receipt is the audit log: one entry per run, forever, never edited afterward.

Then append one line to `brain/memory.md` recording the approved move plan and the counts, and run the archive check per `lib/archive-rule.md`.

## Step 11: On REJECT

1. Delete the plan file at `projects/file-organization/plans/tidy-plan-*.md`. This is the only deletion this skill is allowed. Confirm first that its `## Execution record` is empty; if it is not, the plan holds approved-unexecuted or already-executed actions and the sixth hard rule forbids the delete. In that case keep the file, say so, and offer `rollback`.
2. Append a rejection entry to `projects/file-organization/memory.md`: timestamp, plan path, "REJECTED, no files moved."
3. Confirm: "Plan rejected. Nothing moved."

## Step 12: On EDIT

Step through each row matching the client's filter. For each row show the filename, the first 100 characters of content for text or the EXIF block for images, the proposed destination, the confidence, and the reason.

The client answers `approve`, `reject`, or `change-to <path>`. Act only on per-row decisions. High-confidence rows skip review unless the client asks to see them too.

A `change-to` path outside the allow-zone is refused on the spot, per the second hard rule, and the row stays unchanged.

When the walk is done, execute the approved rows per Step 9.

---

## Rollback

Every other mutating skill in askOS offers an undo. This one does too, and it is the difference between a client who approves a plan and a client who reads every row twice at midnight.

**Trigger:** `/tidy-downloads rollback`, or the client says "undo the last tidy". Optionally with a plan filename to roll back an older run.

**Interactive only.** Rollback never fires on a schedule and is never invoked by another skill without a typed word.

1. **Find the plan.** Default to the most recent plan file in `projects/file-organization/plans/` that has a non-empty `## Execution record`. If the client named a plan, use that one. No plan with an execution record means there is nothing to undo: say so and stop.

2. **Read the execution record back.** Each line gives the original path and the path the file was moved to. This is the source of truth, not the proposal table above it, because the proposal includes rows that were rejected or that failed.

3. **Build the reverse plan.** Replay the moves in reverse: last executed first, back to first executed. Each reverse row moves the file from its current path to its original path. Verify per row before proposing:
   - The file is still at the destination path. If it is not, the client moved or renamed it since; mark the row `skipped, file no longer at destination` and do not guess where it went.
   - The original path is free. If something now occupies it, mark the row `skipped, original path occupied` and leave both files alone.
   - Both paths are inside the same allow-zone. A reverse move that would leave the allow-zone is refused, which cannot happen if Step 9 behaved, and is a bug worth reporting if it does.

4. **Write the reverse plan** to `projects/file-organization/plans/rollback-YYYY-MM-DD-HHmm.md`, with the same table shape plus a `Skipped` section, and save it to Drive in `Ops/tidy-plans/` per `lib/output-contract.md`.

5. **Report and wait.** Same gate as Step 8. Reply **APPROVE ALL** to reverse every row, **REJECT** to cancel, **EDIT** to walk rows. No file moves before the typed word.

6. **Execute** per Step 9's rules: move, never copy and delete; verify each move; log failures and continue.

7. **Write the receipt** to `projects/file-organization/memory.md` as a `## Rollback at <ISO timestamp>` entry naming the plan it reversed and the counts, then one line to `brain/memory.md` and the archive check per `lib/archive-rule.md`.

Rollback deletes nothing. It does not remove destination subfolders left empty by the reversal, because an empty folder is harmless and a deletion is not. It does not delete the plan it reversed; that plan is now history and stays on disk with both its execution record and the rollback noted.

Rolling back a rollback is just another rollback: the reverse plan carries its own execution record and can itself be reversed.

---

## Scheduled runs stay plan-only

When this skill fires from a scheduled task:

- **Run Steps 1 to 7. Execute nothing.** Read, classify, write the plan, save it to Drive per `lib/output-contract.md`.
- **Scheduled auto-execute is forbidden.** There is no setting for it, no flag, no "trusted zone" that unlocks it. Attempting to build one is a critical safety violation, not a feature request. The asymmetry is permanent: rejecting a bad plan costs five seconds, undoing a few hundred bad moves costs an afternoon even with rollback, and a headless run has nobody to notice it went wrong. Per `lib/multica.md`, headless is strictly weaker than interactive, never stronger.
- After writing the plan, append to `projects/file-organization/memory.md`:

```markdown
## PLAN WAITING: <ISO timestamp>
- **Plan:** <local path>
- **Drive copy:** <drive_url>
- **Totals:** <N> files planned, <K> flagged for review.
- **Action required:** Review the plan and reply APPROVE ALL, REJECT, or EDIT to execute.
```

- Then one line to `brain/memory.md` and the archive check per `lib/archive-rule.md`, and stop. Offer nothing to nobody.

The client comes back on their own time, sees the PLAN WAITING entry, opens the plan from Drive or from disk, and completes Steps 8 to 10 by hand.

---

## STOP handling

If the client types **STOP** at any point in a run:

1. Halt immediately. No further writes to the file system, not even to finish the row in progress.
2. Report where you were: which step, which files had already moved, and where the plan file is.
3. Wait. Do not undo, do not retry, do not continue, and do not ask whether they would like you to. If they want the moves reversed they will ask for `rollback`.

---

## Failure modes

| Situation | Response |
|---|---|
| `safe-zones.md` missing or malformed | Stop at Step 1 |
| Target allow-zone not on the allow-list | Stop at Step 2 |
| Target allow-zone not on disk | Stop at Step 3 |
| Permission denied reading or moving | Log per file, continue |
| File locked by another process | Log per file, continue |
| Classification failure | Row goes to `_review/unknown/` |
| Disk full mid-execution | Stop, log, surface to the client |
| Drive upload of the plan fails | Take the orphan path in `lib/output-contract.md`. The local plan still stands; never treat a failed upload as a reason to skip the approval gate. |

In every failure mode this skill prefers doing less over attempting a more aggressive recovery. The client is the final decision-maker.

---

## What this skill never does

- Delete any file, with the single plan-file exception in Step 11
- Copy then delete, which is two operations wearing one coat and breaks the never-delete invariant
- Move a file outside the target allow-zone, including into a sibling allow-zone
- Touch any path matching the forbidden list
- Auto-execute on a schedule
- Run on a folder that is not on the allow-list
- Scan below the top level of the allow-zone without an explicit instruction naming the subfolder
- Reorganize its own destination folders
- Keep file contents after the run completes
- Upload files to any external service. The plan is a document about files; the files themselves stay on the client's disk.
- Age files out, for example "delete anything older than 90 days". Old files stay exactly where they are.

---

## When to refuse

Refuse with one clear sentence, name the rule, and do not proceed:

- `safe-zones.md` is missing, unreadable, or empty
- The target is not on the allow-list
- The target does not exist on disk
- The client asks for a file to be deleted, other than a rejected plan file
- The client asks for a file to be moved outside the allow-zone
- The client asks to bypass plan-then-approve, in any wording: "just go do it", "approve everything automatically", "you don't need to show me the plan"

Name the specific rule each time: safe-zones, never-leave, never-delete, or plan-before-execute. A refusal that does not say which fence it hit teaches the client nothing and reads as arbitrary.

---

## Neighbors

Per Pattern C in `lib/dispatch.md`, if the client wants this on a standing schedule rather than run once:

> "`tidy-downloads` sorts one folder now and shows you the plan first.
> If you want it to run every week without being asked, that is `onboard-file-organization`, about 90 minutes to set up properly.
>
> Type **tidy** for the one-time cleanup, or **schedule** to set up the recurring version."

Redirect at most once per turn.
