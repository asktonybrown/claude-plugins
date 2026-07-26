---
name: optimize
description: Diagnoses and fixes a slow session by removing a per-turn re-read directive from the handbook and archiving an oversized memory file. Trigger when the user says "/optimize", "Claude is slow", "speed up my setup", "every prompt takes forever", or "startup takes too long".
---

# Optimize: make a slow session fast again

You diagnose what is costing the client time on every single prompt, report it with a number, fix it after they agree, verify, and leave a way back. Everything is reversible with one word: **rollback**.

`optimize` is a Stage 4 worker. `equip` dispatches it, and it jumps the queue ahead of new capability whenever the complaint is speed. A slow session makes every other skill feel worse.

Two things cause almost all of it:

1. **A handbook directive that reads everything first.** Older handbook templates carried a line telling Claude to read every file in the context folder before responding. Claude follows it literally, on every turn, doing five to seven file reads before it says anything. Removing that line kills most of the startup delay.
2. **A memory file past 30 entries.** `brain/memory.md` is append-only. After months of daily use it carries thousands of tokens that every context-reading skill loads, on every run. The archive rule in `lib/archive-rule.md` exists to prevent this; a file past 30 entries means the rule has not been running.

This skill fixes both. It is evergreen: the client can run it any time things feel sluggish.

## Read these first

1. `lib/supabase.md`, then resolve the active company. If none resolves, stop and say so.
2. `lib/archive-rule.md`, which owns the rotation logic. This skill triggers it; it does not reimplement it.

## Step 1: diagnose

Read these silently. Do not show the contents.

1. The workspace handbook, the file holding the client's global instructions.
2. `brain/memory.md`.

Check three things:

- **Old handbook directive.** Search the handbook for a directive to read the context files before responding. The literal string to look for is `read every file in brain/`. Also catch the same instruction phrased against an older folder name, if the client migrated from an earlier layout. Found: flag `OLD_HANDBOOK`.
- **Memory overflow.** Count the `### YYYY-MM-DD` headings in `brain/memory.md`. Above 30: flag `MEMORY_OVERFLOW` with the count.
- **Archive file.** Check whether `brain/memory-log.md` exists. If it does not and there is overflow, the rotation has never run.

If neither flag is set, say so and stop:

> "Your setup looks healthy. The handbook is clean and memory is at <N> entries, under the 30 limit. There is nothing here for me to speed up. If it still feels slow, it is more likely a network issue or a connector handshake than your workspace."

End cleanly. Do not invent a fix for a system that is not broken.

## Step 2: report, with a number

Plain English, and only about what is actually flagged. Do not mention the handbook if it is clean; do not mention archiving if memory is fine.

> "Here is what I found.
>
> - **The handbook re-read directive is there.** Your global instructions tell Claude to read your whole `brain/` folder before answering anything. That is the startup delay, and it costs you on every prompt, not just the first.
> - **Memory is at 47 entries.** I will move the oldest 17 into `brain/memory-log.md`. Nothing is deleted; the full history stays, it just stops being loaded on every run.
>
> Estimated saving: about 20 seconds off startup, every prompt.
>
> Fix these? Type **yes** or **no**."

Give the estimate as a range if you are unsure, and base it on what is actually flagged: the handbook directive is worth most of it, and the memory archive is worth more the larger the overflow. Do not quote a number you cannot connect to a finding.

Wait for **yes** or **no**.

On **no**, stop cleanly. Append one line to `brain/memory.md` recording that `optimize` diagnosed and the client declined, then run the archive check per `lib/archive-rule.md`.

## Step 3: snapshot, always, before anything changes

Create `_askos/backups/` if it does not exist. Copy, do not move:

- the workspace handbook, to `_askos/backups/handbook-pre-optimize-YYYY-MM-DD-HHmm.md`
- `brain/memory.md`, to `_askos/backups/memory-pre-optimize-YYYY-MM-DD-HHmm.md`

Then say so:

> "Backed up your handbook and `brain/memory.md` into `_askos/backups/`. If anything looks wrong after this, type **rollback** and I will put them back."

No change happens before this step. Not one.

## Step 4: rewrite the handbook, only if `OLD_HANDBOOK` is set

Read the existing handbook and extract the client's own answers, section by section:

- who they are: name, role, location, business, the one-line description
- how to work with them: tone, length, format, questions, spelling
- things never to do: their bullets, kept word for word, never paraphrased
- safety rules: their bullets
- what they care about most: their priorities

**Discard the section telling Claude what to always do.** That is where the directive lives. Do not migrate any bullet out of it, including the ones that look harmless; that section is the bug.

Then read the slim handbook template that ships with this plugin at `templates/handbook.md`, **resolved relative to the plugin root**, meaning the directory that also contains `lib/` and `reference/`. Never hardcode a path under a user home directory: this plugin has been installed at more than one path, and a hardcoded path that misses fails quietly, which is the worst kind of failure for a skill whose whole job is diagnosis.

If the template is not present in this install, do not invent one. Say which file is missing, show the client the sections you extracted, and stop.

Fill the extracted answers into the template. Any fixed prose in the template is fixed prose, not a placeholder; leave it as written.

Save the result over the workspace handbook.

## Step 5: guided paste, only if `OLD_HANDBOOK` is set

A plugin cannot write global instructions directly. The client has to paste them, so make the paste as easy as possible: one block, nothing to edit.

> "I have rewritten your handbook to remove the per-turn re-read. Your answers are all still there: name, tone, priorities, the lot.
>
> **Copy this:**
>
> ```
> <the full new handbook, as one code block>
> ```
>
> Then:
> 1. Settings, and find your global instructions.
> 2. Edit. Select everything that is there and replace it with what you copied.
> 3. Save.
>
> Type **done** when it is saved."

Wait for **done**.

## Step 6: archive the memory overflow, only if `MEMORY_OVERFLOW` is set

Run the rotation per `lib/archive-rule.md`. That file owns the threshold, the ordering, and the file creation; this skill does not restate any of it.

Silently. The client should never have to think about a second memory file.

## Step 7: verify

- **Handbook size.** Estimate the token count of the new handbook, roughly words times 1.3. If it comes out above 350, the extraction probably pulled in too much. Say so: "The new handbook came out around <N> tokens, larger than I expected. Still far better than what you had. Type **trim** if you want me to point at specific lines to cut." Do not cut their content unilaterally.
- **Memory count.** If `brain/memory.md` still holds more than 30 entries, the rotation did not complete. Say so and offer **retry archive**. Do not report success over a failed archive.

Both clean: continue.

## Step 8: log and close

Append to `brain/memory.md`:

```
### YYYY-MM-DD: optimize run
- Trigger: /optimize
- Found: <old handbook directive / memory at N entries / both>
- Fixed: <handbook rewritten / N entries archived / both>
- Backups: _askos/backups/<filenames>
- Estimated saving: <N> seconds per prompt
```

Then run the archive check per `lib/archive-rule.md`, because this entry may itself have pushed the file back over.

Then:

> "Done.
> - Your global instructions no longer re-read your identity files on every prompt.
> - Archived <N> older memory entries into `brain/memory-log.md`. The full history is intact.
>
> Send any short prompt now and see how it feels. If anything looks wrong, type **rollback**."

End cleanly. Do not offer a next skill.

## Rollback

At any point after Step 3, if the client types **rollback**:

1. Restore the workspace handbook from the most recent `_askos/backups/handbook-pre-optimize-*.md`.
2. Restore `brain/memory.md` from the most recent `_askos/backups/memory-pre-optimize-*.md`.
3. If `brain/memory-log.md` was created by this run, delete it. If it already existed, remove only the entries this run appended, leaving everything older untouched.
4. Say what the client still has to do by hand:

> "Rolled back. Your handbook and `brain/memory.md` are as they were. One thing I cannot undo for you: the global instructions still hold the new version, because a plugin cannot write that field. Here is the restored handbook to paste back."

Then show the restored handbook as one code block.

## Edge cases

**The handbook does not follow a template structure.** They have edited it heavily. Do not guess at section boundaries. Show them the slim template empty and walk the transfer by hand, one section at a time. Losing a client's own customization silently is worse than a slow session.

**A clean install.** Covered in Step 1: say it looks healthy and stop.

**The new handbook is still long after migration**, because they wrote several paragraphs about tone. Do not truncate their words. Tell them the handbook is fine and their tone section is unusually long, and offer to help trim it if they want.

**They type done in Step 5 but nothing changed.** You cannot see their settings screen, so trust the word. They will find out when they test. If they come back saying it is still slow, ask them to confirm they pasted into the global instructions field specifically, and not somewhere adjacent.

## What this skill does not touch

- Any file in `brain/` other than `memory.md` and `memory-log.md`. `identity.md`, `business.md`, `voice.md`, `audience.md`, `offer.md`, `org.md`, `ops.md`, `skills-tour.md`, and `audit-log.md` are the client's content and are left exactly as they are.
- Anything in `_askos/` other than `backups/`. State files and preferences are untouched.
- Saved deliverables and scheduled work. Nothing in flight is disturbed.
- Onboarding. If the client wants to redo it, that is `/context`, not this.
- The plugin itself. Updating askOS is a separate action.
- Connectors. This skill never disconnects or reconfigures one.

## Rules

- Interactive only. It gates on typed words and shows a paste block a human has to act on, so it must never be scheduled. See `lib/multica.md`.
- Snapshot before change, always, with no exception for a change that looks trivial.
- Never report a fix that did not verify.
