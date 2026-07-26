# Mode: map

**Migration.** Reads a folder the client already keeps files in and proposes how to fold it into the tree.

Interactive only. See `lib/multica.md`.

Read `SKILL.md` first, including the tree diagram, the four design decisions, and the safety rules. This file assumes all three.

---

## The one exception in this skill

Every other mode is purely additive: it creates folders and `_meta.md` files and touches nothing that was already on the disk. `map` is the single place where an existing file can move, and it is fenced accordingly.

> "I propose. I do not execute. A file moves only from a plan the user has read and approved by typing the word, one file per approved row, and never as a side effect of building the tree."

> "I never delete. Not a source file, not an emptied source folder, not a duplicate. If a file looks redundant, it moves to `_review/` inside the tree and a person decides."

> "I never move a file out of the tree, and I never move a file between two folders that are both outside the tree. Every approved move ends inside `<root>`."

> "If a destination already has a file with that name, the row is skipped and reported. I never overwrite and I never auto-rename to `-2`."

The reason for the fence: the folders clients already keep files in are the ones holding signed contracts and original camera media. A wrong move is recoverable in principle and never recovered in practice, because nobody notices for six months.

---

## Step 1: Preconditions

Read `scaffold_root` from `_askos/state.md`. If it is null, stop and point at **init**. There is nothing to map into yet.

Resolve the company per `lib/supabase.md`, then the membership check.

Walk the current tree with `device_list_dir` recursive so the plan can name real destination paths. A plan that proposes a destination which does not exist is a plan the client cannot check.

## Step 2: Ask for the source folder, once

> "Which folder do you want folded in? One path. It should be somewhere you already keep client work, not a downloads folder: sorting a downloads folder is `tidy-downloads`, which is a different job with different rules."

If the source is inside `<root>`, stop. Rearranging the tree is not this mode's job.

If the source is on the `tidy-downloads` allow list, say so and offer the redirect once, per Pattern C in `lib/dispatch.md`:

> "`<path>` is on the tidy allow list, so it is a folder that gets sorted weekly. `map` is for a folder of real client work that should become part of the tree permanently.
>
> Type **map** to fold it in anyway, or **tidy** to sort it in place instead."

## Step 3: Get access, once

Call `device_list_dir` on the source. If it returns a names-only skeleton, call `device_request_folder_access` for the source folder alone, with a reason the client will recognize:

> `reason: Read <folder> to propose how its contents fold into the askOS entity tree. Nothing is moved without your approval.`

One dialog, one folder. If the client declines, stop and do not re-ask this session.

## Step 4: Read the source, structure first

Walk it recursively, up to depth 5. Read **structure**, not contents:

- folder names, nesting, file counts, total size per folder
- file names, extensions, modified dates
- the oldest and newest file in each folder, which is what tells you whether a folder is live or an archive

Open a file only when the folder name is genuinely ambiguous and a single filename would settle it. Do not read contracts to classify them. Do not read media at all. Nothing leaves the device, nothing is cached after the run.

If the tree is larger than a few hundred folders, propose at the top two levels and say so. A plan nobody reads is not consent.

## Step 5: Classify each source folder against the tree

For each folder in the source, decide which level of the tree it corresponds to, and say why in one clause.

| Signal in the source | Likely level |
|---|---|
| Named for a business, a legal entity, or a three-letter code | entity |
| Named for a brand, a site, or a logo set | brand |
| Named for a thing the client makes or delivers | product |
| Named with a price, a cohort, a year, or the word offer | offer |
| Named with a channel or a quarter, holding ads and reports | campaign |
| Contracts, invoices, tax, insurance | `<ENTITY>/_shared/` subfolders |
| Logos, fonts, brand guidelines | `brands/<brand>/_shared/brand-assets/` |
| Camera originals, project files, exports | `products/<product>/raw-media/` |
| Nothing matches | `_review/unmapped/` |

**Never invent a bin.** A folder that fits nowhere goes to `_review/unmapped/` inside the tree, with its reason, so a person decides. Generic destinations like `Misc/` are how a migration becomes a second unsorted pile.

Confidence, per row:

- **High:** the folder name and its contents both point at one level and one existing node.
- **Medium:** one signal points, the other is silent.
- **Low:** a guess. Low rows go to `_review/unmapped/` regardless of what they look like.

## Step 6: Note what the tree is missing

A source folder often names a product or an offer the tree has no node for. That is a finding, not a blocker.

List those separately, and say plainly that the fix is a different mode:

> "Three folders point at products that are not in the tree: `Retainer Clients`, `Podcast Edits`, `Course V2`. They are also not in `brain/business.md`, which is why they have no node. Add them there and run **entity**, then re-run **map** and these rows will have somewhere to go."

Do not create nodes from folder names. A folder is not evidence that a product exists; `brain/business.md` and the database are.

## Step 7: Write the plan to a file

Save it inside the tree, at `<root>/_review/map-plans/map-plan-YYYY-MM-DD-HHmm.md`. It goes in the tree rather than in the source, because the source is the thing being emptied and a plan should not be one of the files that moves.

```markdown
# Map plan: <source path> into <root>

**Summary:** <N> source folders read, <F> files, <M> moves proposed, <K> to `_review/unmapped/`, <S> skipped for collisions.
**Confidence:** <A> high, <B> medium, <C> low.

## Moves

| Source | Destination | Files | Why | Confidence |
|---|---|---|---|---|
| Clients/Acme/Contracts | ASK/_shared/contracts | 14 | contracts and signed PDFs | high |
| Brand/Logos-final | ASK/brands/ask/_shared/brand-assets | 31 | logo set | high |
| Old stuff 2023 | _review/unmapped | 92 | folder name says nothing, mixed contents | low |

## Skipped

| Source | Reason |
|---|---|
| Clients/Acme/Contracts/nda.pdf | a file called `nda.pdf` is already at the destination |

## Missing nodes

| Source folder | Would need | Fix |
|---|---|---|
| Course V2 | a product node under `ask` | add it to `brain/business.md`, then run **entity** |
```

One row per source folder, not per file, unless a folder splits across destinations. Every row shows a real destination path that exists in the tree today, or `_review/unmapped/`.

## Step 8: Report and wait

> "Plan written to `<path>`. 48 source folders, 1,204 files, 39 moves proposed, 6 folders going to `_review/unmapped/`, 2 rows skipped for name collisions.
>
> Read the plan. Then type **approve** to execute every row, **reject** to cancel, or **edit** to walk the medium and low confidence rows one at a time."

Also give the client the short version they can judge without opening the file: the three biggest destinations by file count, the five lowest confidence rows, and any row where a whole folder of contracts or media moves in one go.

**Wait.** Do not move anything without the word. A scheduled run never reaches this step, because this mode is interactive only.

## Step 9: On approve, execute one row at a time

For each approved row, for each file in it:

1. Confirm the destination folder exists. If it does not, create it with `mkdir -p`. Never create a destination outside `<root>`.
2. Check for a name collision at the destination. If there is one, skip the file and log it. Never overwrite and never auto-rename.
3. Move the file with a single `mv` through `device_bash`. One file, one command. Never copy then delete: that is two operations, and the second one is a delete.
4. Verify the file is at the destination and report if it is not.

Failures that get logged and do not stop the run: permission denied, file locked, destination collision, path too long. On any failure the file stays where it is. The skill never leaves a file in an ambiguous state.

Leave the emptied source folders in place. Removing them is a delete.

## Step 10: On reject or edit

**reject.** Move nothing. Leave the plan file where it is, in `_review/map-plans/`, and say so. This skill does not delete its own plan, unlike `tidy-downloads`, because a map plan is also a record of what the old folder looked like and that is worth keeping.

**edit.** Walk the rows matching the filter, one at a time. For each: source, file count, proposed destination, confidence, reason. The client answers `approve`, `reject`, or `send to <path>`. High confidence rows are skipped unless the client asks to see them. When the walk is done, execute the approved rows per step 9.

## Step 11: Receipt

Append to `brain/memory.md`, and write the same block to the bottom of the plan file so the plan becomes its own receipt:

```markdown
## Map at <ISO timestamp>
- Source: <path>
- Plan: <path>
- Counts: proposed=<N> approved=<M> moved=<X> skipped=<S> failed=<F>
- To _review/unmapped: <K>
- Failures: <one line each, with reason>
```

Then run the archive check per `lib/archive-rule.md`.

---

## STOP

If the client types `STOP` at any point, halt immediately, make no further writes, and report exactly which files have already moved and which have not. Do not offer to undo, do not retry, and do not continue without a new instruction.

---

## Failure modes

| What happens | What you do |
|---|---|
| `scaffold_root` null | Stop. Point at **init**. |
| Source is inside the tree | Stop. This mode does not rearrange the tree. |
| Source is on the tidy allow list | Offer the redirect once, then take the client's word. |
| Access declined | Stop. Do not re-ask this session. |
| Source has thousands of folders | Plan at the top two levels and say so. |
| A source folder matches no node | `_review/unmapped/`. Never invent a bin, never create a node from a folder name. |
| Destination collision | Skip the file, log it. Never overwrite, never auto-rename. |
| Client approves nothing | Move nothing. Keep the plan. |
