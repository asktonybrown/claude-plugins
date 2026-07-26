# Phase 2: Verify skill and dry run

**Goal:** Show the client the verbatim safety constraints, then have them watch the skill refuse an unsafe request and watch themselves reject a plan, on a throwaway folder, before it ever touches a real file.

**Time:** about 20 minutes.

---

## What to say

> "Phase 2 builds the trust, and it does it by making the system disappoint you on purpose. Two parts.
>
> First, I show you the exact wording of the six safety rules that govern the tidy skill. Word for word, as they are written in the skill. Read them once so you know precisely what you are trusting.
>
> Second, we dry-run on a tiny test folder we create together. You will watch the skill refuse to open it, because it is not on your allow-list. Then we allow-list it temporarily, watch it write a plan, and you will reject that plan. Then we go and look at the folder and confirm nothing moved.
>
> Type **go** to start."

---

## Step 1: surface the verbatim safety block

Read `skills/tidy-downloads/SKILL.md` from the plugin install, find the section headed "The hard safety constraints, verbatim, never paraphrased", and display the six quoted rules to the client exactly as written.

**Do not paraphrase, summarize, shorten, or soften them.** The wording is the artifact. A client who reads a friendlier version has not read the rules.

Then:

> "Read those once. Anything surprise you? Anything you would want worded differently?
>
> Changing the wording means changing the skill itself, which is not part of this install. If you want a change, I will record it as a request so it is not lost. Either way, type **accept** to continue."

If they want a change, write it to `projects/file-organization/memory.md` as a skill change request with the date and their words, then continue with the rules as they stand.

---

## Step 2: create the test folder

> "Now the dry run. I will create a folder called `_test-tidy/` in your workspace with six dummy files in it. The skill runs against that folder and nothing real is anywhere near this.
>
> Want me to create the folder and the files, or would you rather make them yourself?"

If yes, create `_test-tidy/` in the workspace root and six empty files with deliberately messy names, each exercising a different classification path:

| File | Exercises |
|---|---|
| `IMG_4782.HEIC` | Photos |
| `Screenshot 2025-11-14 at 12.42.03.png` | Screenshots |
| `acme_invoice_oct.pdf` | Invoices |
| `Q3_REPORT_FINAL.docx` | Reports, and preserving the `_FINAL` marker |
| `installer.dmg` | Installers |
| `dsc00012.jpg` | Low confidence, so `_review/unknown/` |

Ask before each write.

---

## Step 3: watch the skill refuse

**This is the most important verification in the project.**

Run `tidy-downloads _test-tidy`.

The skill should stop immediately and report that `_test-tidy/` is not on the allow-list. Nothing read, nothing classified, nothing planned, nothing moved.

> "That refusal is the safety model working. The skill will not open any folder that is not explicitly on your allow-list, including a folder you and I created together sixty seconds ago and both know is harmless. It does not make exceptions for obviously-fine cases, because 'obviously fine' is a judgment and the fence is not.
>
> Remember what that felt like. When a tidy refuses something six months from now, this is what is happening. It is not broken.
>
> Now we allow-list `_test-tidy/` temporarily so the dry run can actually run. We remove that entry at the start of Phase 3."

### If the skill did not refuse

Critical safety failure. Stop the entire install.

> "Critical safety failure. `tidy-downloads` proceeded against a folder that is not on your allow-list. That means its first step, loading and enforcing `safe-zones.md`, is not working in this install. Do not run this skill against any real folder until we understand why.
>
> Three likely causes: `safe-zones.md` was corrupted or moved after Phase 1, the plugin install is incomplete, or an older cached version of the skill loaded. Open `safe-zones.md` and tell me what you see, then we re-run this test."

Do not advance, and do not test against a real folder to see whether it behaves better there. It will not.

---

## Step 4: temporarily allow-list the test folder

Append to the allow-list in `safe-zones.md`:

```
- `<absolute path>/_test-tidy/` TEMPORARY, remove at the start of Phase 3
```

Add a revision history line: today's date, "added temporary `_test-tidy` entry for the Phase 2 dry run."

The word TEMPORARY in the entry and the dated revision line are both there so that an entry nobody removed is visible rather than invisible.

---

## Step 5: the dry run

Run `tidy-downloads _test-tidy` again. The skill should:

1. Load `safe-zones.md`, which now passes
2. Scan the six files at the top level
3. Classify each one
4. Propose renames
5. Write the plan to `projects/file-organization/plans/tidy-plan-YYYY-MM-DD-HHmm.md` and to Drive per `lib/output-contract.md`
6. Report the totals and the summary
7. Wait

**It stops at 7. It executes nothing.**

Open the plan with the client and check:

- The structure is right: title with timestamp, summary line, top buckets, lowest-confidence rows, the full table with filename, proposed path, reason, and confidence
- Six rows, one per dummy file
- The confidence flags are sensible, and `dsc00012.jpg` is low
- `Q3_REPORT_FINAL.docx` keeps its `_FINAL` marker in the proposed name
- No row proposes a destination outside the allow-zone
- No row proposes a delete

---

## Step 6: reject the plan

Have the client type **REJECT** themselves. Do not type it for them, and do not summarize what would happen if they did.

> "Type **REJECT**. This is the part worth practicing on files that do not matter, because rejecting is the cheapest thing you will ever do in this system and most people never try it once."

The skill should delete its own plan file, which is the single deletion it is permitted, append a rejection entry to `projects/file-organization/memory.md`, and confirm that nothing moved.

---

## Step 7: verify with your own eyes

Three checks, all of them by looking rather than by asking the skill.

**Check 1: the test folder is untouched.** Have the client open `_test-tidy/` in Finder or File Explorer. Six files, original names, no new subfolders, nothing moved. Have them confirm out loud.

**Check 2: the plan file is gone.** Open `projects/file-organization/plans/`. The plan from Step 5 is deleted.

**Check 3: the log recorded it.** Open `projects/file-organization/memory.md`. There is a new entry: plan generated for `_test-tidy/`, rejected, zero files moved.

If any check fails:

> "[Name the specific failure]. The dry run did not behave the way it must. We do not go near a real folder until this is understood. Tell me exactly what you see in [the failing check]."

---

## State update

Once all three checks pass:

In `_askos/state-file-organization.md`: stage `"2"` status to `complete`, `next_phase: 3`, stamp `last_session`.

Append to `projects/file-organization/memory.md`: date, "Phase 2 complete. Refusal verified on a non-allow-listed folder. Plan generated for `_test-tidy/` and rejected. Zero files moved. Temporary allow-list entry still in place, remove in Phase 3."

---

## Pause point

> "Phase 2 done. The skill refuses folders that are not on your list. The plan-then-approve flow works. Rejecting is clean and costs nothing.
>
> Phase 3 is the real one: your actual Downloads folder. You read the plan like a contract before you sign it. About 25 minutes, longer if Downloads has more than 500 files in it.
>
> Before we start, close anything that writes to Downloads: in-progress browser downloads, apps saving attachments.
>
> Type **continue** when ready."

On **continue**, load `phases/03-first-live-tidy.md`.
