# Mode: entity

**Creates one entity branch from the company row**, including the brands and products already recorded, down to any offers and campaigns already on file.

Interactive only. See `lib/multica.md`.

Read `SKILL.md` first, including the tree diagram and the four design decisions. This file assumes both.

This mode is the one that gets run against sixteen entities at once, so it is built to show the whole plan before touching anything, and to be safe to run twice.

---

## Step 1: Preconditions

Read `scaffold_root` from `_askos/state.md`. If it is null, stop:

> "The tree root is not set, so there is nowhere to put this. That is **init**, one question and about a minute."

Confirm the root still lists through `device_list_dir`. A root that was granted in a previous session may need access again; request it once, per the rule in `init` step 5.

## Step 2: Resolve the company

Per `lib/supabase.md`, in order, stopping at the first hit. Then the membership check. Two rows means an ambiguous entity code: show both, ask, never pick.

```sql
select id, name, entity, drive_id, drive_folder_id, drive_folder_url,
       freedcamp_project_id, ghl_location_id, ghl_enabled,
       industry, website_url, provisioned_at, provisioning_state
from companies
where id = $1 or lower(entity) = lower($2)
limit 2;
```

Null identifiers are not a reason to stop. They are a reason to write `_meta.md` fields as empty and to name the gap in the report. A tree built around a company with no `freedcamp_project_id` still works; it just cannot route tickets yet, and the client should hear that in one clause.

## Step 3: Read what exists in the database

Brands, from Supabase, which is authoritative:

```sql
select id, brand_name, entity, tagline, drive_folder_id, website_url, status
from brands
where company_id = $1
order by brand_name;
```

Products, offers, and campaigns come from `brain/business.md`, in the Brands table and the Offers by product class table. `brain/` is a projection, so treat it as a read-only picture of what the client has told the system. Where the projection and Supabase disagree about a brand, Supabase wins and the disagreement goes in the report.

**No brand rows at all.** The entity gets one brand level named with the lowercase entity code, per design decision 1. Say so rather than skipping the level:

> "No separate brands on file for ASK, so the brand level is named `ask`. That looks redundant and it is, on purpose: every other skill in askOS assumes one path shape, and giving them two shapes to handle costs more than one repeated word."

## Step 4: Resolve the product taxonomy

Every product node carries three generated fields: `product_class`, `ticket_prefix`, and `freedcamp_project_id`. They are not invented and they are not asked for. They come from the askOS taxonomy, keyed on the nine product classes.

| product_class | code | ticket_prefix | freedcamp_project_id |
|---|---|---|---|
| content | SOC | POD- | 3748429 |
| consulting | CON | CON- | 3748428 |
| coaching | COA | COA- | 3748427 |
| event | EVT | EVE- | 3748426 |
| service | SER | SER- | 3748425 |
| saas | APP | SAA- | 3748424 |
| course | DIG | COU- | 3748423 |
| merch | MER | MER- | 3748422 |
| community | AFF | AFF- | 3748421 |

A product whose class is not one of these nine is a data error, not a new class. Do not create the node. List it in the report as unclassified and point at `brain/business.md`, where the class word is what routes the ticket.

Product types sit one level below the class and refine the prefix, for example `coaching` splits into `ZOE-`, `ARI-`, and `FDC-`. Record the type in `_meta.md` when `brain/business.md` names one; leave it empty otherwise. Do not guess a type from the product name.

## Step 5: Build the plan

Compute every node the branch needs, then subtract everything already on disk. Walk the existing tree with `device_list_dir` recursive before you plan; a node that exists is a skip, not a create, and it must show in the plan as a skip.

Slug rules, from `SKILL.md`: lowercase, hyphens, short. Derive a slug from the recorded name, then shorten it. `ASK Framework: Automation, Skills & Knowledge - 6 weeks` becomes `ask-framework`, not `ask-framework-automation-skills-knowledge-6-weeks`. The full name lives in `_meta.md`. Show the client the slug you chose next to the name it came from, so a bad shortening gets caught before it is a path.

## Step 6: Show the plan and wait

Any branch is more than one node, so this always gates. Show the tree, in full, as a tree. Not a table of paths, and not a summary count on its own.

> "Here is the branch for ASK. 23 folders and 8 `_meta.md` files. Nothing existing is touched, and 3 folders already there are marked skip.
>
> ```
> ASK/
>   _meta.md
>   _shared/  brand-assets/  contracts/  finance/  legal/
>   brands/
>     ask/                                  single brand, named for the entity
>       _meta.md
>       _shared/  brand-assets/  style-guide/
>       products/
>         ai-agent-academy/                 community, AFF-, project 3748421
>           _meta.md
>           _shared/  delivery/  raw-media/  docs/
>           offers/
>         managed-agents/                   consulting, CON-, project 3748428
>           _meta.md                        skip, already there
>           ...
> ```
>
> Type **create** to build it, **skip** to leave it, or name a slug you want changed."

For a bulk run across many entities, show the full tree for the first entity and a per-entity line for the rest, then the totals. The client needs to see the shape once and the scale once:

> "16 entities, 41 brands, 96 products, 12 offers, 3 campaigns. 604 folders and 152 `_meta.md` files.
>
> The shape above repeats for each one. Full paths are in the plan I can write to a file if you want to read it properly before deciding.
>
> Type **create** to build all 16, or name one entity to start with."

Offer the single-entity start. A client looking at 604 folders will usually rather see one branch land correctly first, and a bulk run that goes wrong is sixteen times the cleanup that this skill is not allowed to do.

## Step 7: Create, in lineage order

Top down, entity before brand before product before offer before campaign. A child created before its parent means `mkdir -p` invents an intermediate folder with no `_meta.md`, which reads as drift on the next audit.

For each node:

1. `mkdir -p` for the node and its fixed subfolders, through `device_bash`. One command per node.
2. Generate `_meta.md` from the matching template in `templates/`, filling only the generated fields, from the database row and the taxonomy table above. Hand fields keep their `~~placeholder`.
3. Send it across with `device_commit_files`.
4. Verify the folder lists.

**Never overwrite an existing `_meta.md`.** If one is there, read it, compare the generated fields, and record any difference for the report. Leave the file alone. A `_meta.md` a human has annotated is worth more than a fresh one, and the difference is what `audit` mode exists to surface.

If a node fails, log it and continue with the rest of the branch. Report every failure at the end with its reason. Do not unwind: this mode has no delete verb and partial trees are safe, because a re-run skips what is there.

## Step 8: Update the registry

Rewrite `_index.md` at the root with the new counts, one row per entity, and a fresh `Last indexed` timestamp. The registry is generated, so rewriting it whole is correct.

## Step 9: Report

Counts first, gaps second, next action third.

> "ASK branch built. 20 folders created, 3 skipped because they were already there, 8 `_meta.md` files written.
>
> Two things to know. `Local Real Estate Listing Videos` has no product class in `brain/business.md`, so it has no folder and no ticket prefix; add the class there and re-run this mode. And none of the four products has an offer yet, so nothing under them has a price on file.
>
> Next is **offer**, which adds one offer under a product, about a minute each."

## Step 10: Log

Append one line to `brain/memory.md`: mode, entity, created count, skipped count, failure count. Then run the archive check per `lib/archive-rule.md`.

If this run learned anything that belongs in `companies` or `brands`, write it there and refresh the `brain/` projection per `lib/supabase.md`, leaving the projection marker in place.

---

## Failure modes

| What happens | What you do |
|---|---|
| `scaffold_root` null | Stop. Point at **init**. |
| No company resolves | Stop. Point at `/provision`. |
| Ambiguous entity code | Show both rows. Ask. Never pick. |
| Product class not one of the nine | Do not create the node. Report it as unclassified. |
| Entity folder already exists in full | Report it as complete and offer **audit** instead. |
| `_meta.md` already exists | Read, compare, leave it. Report the difference. |
| A node fails mid-branch | Log, continue, report at the end. Never unwind. |
| Client names a slug change | Change it in the plan and show the plan again. Do not create while a slug is in dispute. |
