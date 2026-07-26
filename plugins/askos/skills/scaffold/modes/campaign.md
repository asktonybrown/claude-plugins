# Mode: campaign

**Adds one campaign node under an existing offer**, with `creative/`, `copy/`, and `reports/`.

Interactive only. See `lib/multica.md`.

Read `SKILL.md` first, including the tree diagram and the four design decisions. This file assumes both.

A campaign is one push at one offer through one channel, in one window. Two channels is two campaigns. The same channel again next quarter is a new campaign, not a reopened one, because the point of the level is being able to compare them.

---

## Step 1: Preconditions

Read `scaffold_root` from `_askos/state.md`. If it is null, stop and point at **init**.

Resolve the company per `lib/supabase.md`, then run the membership check.

## Step 2: Find the offer, asking at most two questions

A campaign needs a full parent path:

`<ENTITY>/brands/<brand>/products/<product>/offers/<offer>/campaigns/`

If the user named the offer and exactly one offer node matches, use it and say which one. If several match, ask once, listing full paths. If none matches, stop and hand back:

> "There is no offer folder for that yet, and a campaign has to hang off one. **offer** adds it in about a minute, then this mode puts the campaign underneath. Type **offer**."

Do not create the offer here. This mode creates one node.

## Step 3: The four fields

A campaign `_meta.md` carries `channel`, `dates`, `budget`, and `status`. None of them exist in Supabase, so all four are hand fields, and this is the one mode where asking the client is correct rather than a source-of-truth error.

Ask in one message, as four short prompts, because they are one decision and splitting them across four turns is a worse experience than one small form:

> "Four things for the campaign file:
>
> Channel, one word: `fb`, `ig`, `yt`, `email`, `organic`, `partner`, or something else.
> Dates, start and end. An end date can be `open`.
> Budget, a number or `none`.
> Status: `planned`, `live`, `paused`, or `done`."

Anything the client leaves out stays as `~~placeholder`. Do not guess a budget and do not default a status to `live`. A campaign folder marked live that is not live will show up in someone's weekly report as real spend.

## Step 4: Name and slug

The slug is the shortest thing that still identifies the push. Channel plus period is usually enough:

`q3-fb`, `q3-email`, `launch-yt`, `blackfri-ig`

Not `q3-2026-facebook-cold-traffic`. A campaign path is already the deepest thing in the tree, about ten segments before the first real file, and some tool downstream will truncate it. The long name goes in `_meta.md`, where it is searchable.

Show the client the slug next to the name it came from and take a correction if they want one.

## Step 5: Check for a collision

List the offer's `campaigns/` folder. If the slug is there, stop. Do not auto-suffix.

> "`campaigns/q3-fb` already exists. If this is a second Facebook push in the same quarter, give it a slug that says so, like `q3-fb-retarget`."

That prompt is worth the extra turn: two Facebook campaigns in one quarter with assets mixed into one folder cannot be told apart afterward, and this skill cannot move files to separate them later.

## Step 6: Create

One node, so no plan gate. Show the exact path, then create it in the same turn:

> "Creating `ASK/brands/ask/products/ask-framework/offers/ask-framework-spring/campaigns/q3-fb/`, plus `creative/`, `copy/`, and `reports/`."

1. `mkdir -p` for the campaign node and its three subfolders, through `device_bash`. One command.
2. Generate `_meta.md` from `templates/_meta-campaign.md`. The parent chain, the offer, and the product class come from the tree and are generated; the four fields from step 3 are hand fields and are marked as such.
3. Send it across with `device_commit_files`.
4. Verify the folder lists.

A campaign node has no `_shared/`. Nothing hangs below it, so there is nothing for siblings to share, and an empty `_shared/` at the bottom of the tree is just a folder people put things in by accident.

## Step 7: What goes where

Say this once, when the folder is new:

> "`creative/` is images and video. `copy/` is the words: ad text, subject lines, scripts. `reports/` is what the channel gave back: exports, screenshots, spend. Three folders, and the split is what lets a later audit tell a campaign that ran from a campaign that was only ever planned."

## Step 8: Update the registry

Rewrite `_index.md` at the root with the new campaign count for that entity and a fresh `Last indexed` timestamp.

## Step 9: Report and name the next action

> "Campaign folder created, status `planned`, budget blank.
>
> When it goes live, change `status` in the `_meta.md`. **audit** reads that field, so an offer with three campaigns all still marked `planned` is something it will flag."

## Step 10: Log

Append one line to `brain/memory.md`: mode, the full campaign path, channel, and status. Then run the archive check per `lib/archive-rule.md`.

---

## Failure modes

| What happens | What you do |
|---|---|
| `scaffold_root` null | Stop. Point at **init**. |
| Offer node does not exist | Stop. Point at **offer**. Never create the parent chain here. |
| Several offers match the name | Ask once, listing full paths. |
| Slug already exists | Stop. Never auto-suffix. Suggest a distinguishing slug. |
| Client gives no budget or status | Leave the field as `~~placeholder`. Never default `status` to `live`. |
| Folder create fails | Report the path and the reason. Create nothing else. |
