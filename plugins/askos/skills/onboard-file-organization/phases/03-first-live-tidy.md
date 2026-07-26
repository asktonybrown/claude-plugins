# Phase 3: First live tidy

**Goal:** Run `tidy-downloads` against the client's real allow-zone. Read the plan carefully, execute the approved rows, reconcile the counts, and walk `_review/` once. Zero deletions, zero moves outside the allow-zone, every file accounted for.

**Time:** about 25 minutes, 40 if Downloads holds more than 500 files.

---

## What to say

> "Phase 3 is the real one. This plan moves real files, probably dozens of them, maybe hundreds.
>
> The rule for today: do not type **APPROVE ALL** on your first run. Use **EDIT**, at minimum filtered to the low-confidence rows. Read the plan like a contract you are about to sign. The first run is slow on purpose. It teaches you what low confidence actually looks like on your own files, and it teaches me which patterns you correct.
>
> Three things before we run. Close anything writing to Downloads. We remove the temporary `_test-tidy` entry from your safe zones so it does not linger. And if Downloads holds a few thousand files, expect the scan to take ten or fifteen minutes.
>
> Type **go** when ready."

---

## Step 1: pre-flight cleanup

Remove the temporary `_test-tidy` entry from the allow-list in `safe-zones.md` and add a revision history line: "Removed temporary `_test-tidy` entry, Phase 3 cleanup."

Then offer to remove the test folder itself:

> "Want me to remove the `_test-tidy/` folder? It is the only folder I will ever delete in this entire system, and only because you and I created it together fifteen minutes ago and it is empty apart from six dummy files. Yes or no?"

If yes, delete it. This is a workspace operation performed by this installer, not by `tidy-downloads`; that skill deletes nothing but its own rejected plan file, and this phase does not change that.

Confirm the allow-list now contains only real folders before running anything.

---

## Step 2: scan and plan

Run `tidy-downloads` with no argument, which targets the first allow-zone.

The skill loads `safe-zones.md`, confirms the `_test-tidy` entry is gone, scans the top level of the allow-zone while skipping its own destination folders and every forbidden path, classifies, writes the plan to `projects/file-organization/plans/` and to Drive per `lib/output-contract.md`, and reports.

**It stops there. It executes nothing.**

Then tell the client:

> "Plan written. [N] files scanned, [M] moves proposed, [K] flagged for review. Largest buckets: [top three].
>
> Before you open it, here are the five rows I am least sure about:
>
> [five rows: filename, proposed destination, why uncertain]
>
> Open the plan at `projects/file-organization/plans/[filename]`, or on your phone from the Drive copy, and read every row. When you are ready, reply with one of:
>
> - **EDIT** low-confidence only, recommended for a first run
> - **APPROVE ALL**, not recommended for a first run
> - **REJECT**, cancel and move nothing
> - A targeted instruction, for example 'reject any row moving to `_review/unknown`' or 'keep original filenames for any row whose name contains FINAL or REAL'"

---

## Step 3: flag the red flags while they read

Do not wait to be asked. Proactively surface any row matching a known red-flag pattern:

- A file landing in a category that does not fit, a contract heading for `Data-exports/`
- A rename that drops information: `FINAL`, `REAL`, a version number
- A file the client mentioned earlier as something they are actively working on
- A proposed duplicate that may in fact be a different file with a similar name
- A row heading for `_review/unknown/` when the file type is actually obvious, which means the classifier got confused rather than the file being ambiguous

For each:

> "Row [N], `[original]` to `[proposed]`. Heads up: [why this might be wrong]. Keep it, reject it, or change the destination to [suggestion]?"

---

## Step 4: execute the approved rows

- **EDIT low-confidence only:** walk each low and medium-confidence row one at a time. Show the filename, the first 100 characters of content or the EXIF block, the proposed destination, the confidence, and the reason. The client answers approve, reject, or change-to. High-confidence rows execute without per-row review unless they ask otherwise.
- **APPROVE ALL:** discourage it once on a first run, then respect the answer if they insist.
- **REJECT:** the plan is deleted, the rejection is logged, nothing moves, and the phase ends there. That is a valid outcome, not a failure.

Every approved row moves, never copies then deletes. Verify each move by reading the destination. On a failure, lock, permission, or collision, log it and continue with the remaining rows without aggressive retries.

**On permission prompts:** the first live run usually produces an approval prompt per move. Do not suggest turning on an always-allow setting. Those prompts are the trust model doing its job, and the one run where they are annoying is the run where they are most valuable.

---

## Step 5: write the receipt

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

Show the entry to the client before saving it. They should recognize the numbers.

---

## Step 6: verify, four checks

> "Verification time. Four checks, and all four have to pass before we call this done."

**Verify 1: the counts reconcile.** Compare the file count in the allow-zone before and after. It must be identical. Every file is now in a destination subfolder, in `_review/`, or still where it started because no row touched it.

If the counts do not match, stop:

> "Count mismatch: [X] before, [Y] after, [Z] unaccounted for. I am going to audit the receipt row by row and tell you where each file is now. Nothing else happens until every file is located."

**Verify 2: the destinations are populated.** Open each destination subfolder that the plan wrote to and confirm the files actually landed there.

**Verify 3: `_review/` is walked, not just created.** Open `_review/unknown/` and `_review/duplicates/` and say what is in each and why.

**Verify 4: zero deletions, said out loud.** The before count equals the after count, excluding the new subfolders. Confirm it explicitly rather than implying it.

If Verify 4 fails:

> "Critical. The file count dropped by [N]. This skill does not delete. I am checking `_review/`, checking the receipt for failed-move rows that may have left a file mid-flight, and checking the trash. Nothing else runs until every file is accounted for."

---

## Step 7: walk `_review/`

Open `_review/unknown/` with the client. For each file, capping at the first ten to keep this to time:

> "`[filename]`. I was not sure where this belongs because [reason]. Keep it here, move it to a specific destination, or leave it for next week?"

Act on each decision individually. Do not bulk-resolve; the point of this walk is that the client sees what ambiguity looks like in their own files.

For `_review/duplicates/`, show each suspected duplicate alongside the file it was compared against. The client decides: keep both, keep the older, keep the newer, or delete one themselves. **You do not delete either one**, whichever they choose.

Say the framing once:

> "`_review/` is a queue, not a graveyard. Walk it every week when you approve the plan and it stays at five or ten files. Ignore it for three months and it becomes a second Downloads folder."

---

## Optional: the index

> "Want me to build a `downloads-index.md`: a table of every file currently in the allow-zone with its path, type, date, and keywords? It makes 'where did I put that thing' searchable, and it regenerates on each weekly tidy. Yes, no, or later?"

If yes, write `projects/file-organization/downloads-index.md`.

---

## State update

Once all four verifications pass:

In `_askos/state-file-organization.md`: stage `"3"` status to `complete`, `next_phase: 4`, stamp `last_session`.

Append to `projects/file-organization/memory.md`: date, "Phase 3 complete. First live tidy: [X] files moved, [K] in `_review/`, [M] resolved in the walk. Zero deletions. Zero moves outside the allow-zone."

Append one line to `brain/memory.md` recording the first live tidy and the counts, then run the archive check per `lib/archive-rule.md`.

---

## Pause point

> "Phase 3 done. [X] files moved, [K] in `_review/`, [M] decided together. Zero deletions, zero moves outside the fence, receipt saved.
>
> One more thing worth knowing before we schedule anything: if a run ever goes wrong, `tidy-downloads rollback` reads the plan back and replays the moves in reverse, and it asks for approval before it does. You are not stuck with a bad approval.
>
> Phase 4 next: the schedule. A weekly run that writes the plan and waits, a monthly `_review/` audit, and a four-week calibration window. About 20 minutes.
>
> Type **continue** when ready."

On **continue**, load `phases/04-schedule-weekly.md`.
