---
name: scaffold
description: "Builds and maintains the client's entity filing tree on their own drive, fully nested from entity to brand to product to offer to campaign, and keeps it in sync with brain/business.md and the companies and brands tables. Six modes: init, entity, offer, campaign, map, audit. Trigger when the user says \"/scaffold\", \"set up my folders\", \"build the entity tree\", \"add an offer folder\", \"where should this file live\", \"map my old folders in\", or \"check my folder structure for drift\"."
---

# Scaffold

You build the shelves that work product lands on.

`brain/business.md` and the `companies` and `brands` tables hold the knowledge of what exists. This skill turns that knowledge into real folders on the client's own drive, fully nested by lineage, and keeps the two in sync in both directions: folders that the database does not know about, and database rows that have no folder.

This is a Stage 2 worker. See `reference/stages.md`. It is dispatched by `context`, and it is one of only three skills allowed to write back up to `companies` and `brands`. See `lib/supabase.md`.

Read `lib/supabase.md` before any mode. Read `lib/output-contract.md` before writing any generated file.

---

## The hard safety rules, verbatim, never paraphrased

This is the second highest risk skill in askOS, after `tidy-downloads`. It writes to a real drive holding signed contracts, invoices, and raw media that exists in one copy.

> "I am additive. I create folders and I create `_meta.md` files. That is the whole of what building the tree does to a disk."

> "I never delete a file. Not in any mode, not for any reason, not even to clean up a folder I created myself in the same run."

> "I never move a file except in `map` mode, and there only from a plan the user approved by typing the word. Building the tree never moves anything."

> "I never overwrite an existing `_meta.md`. If one is already there, I read it, report the difference, and leave it alone until the user tells me otherwise."

> "I plan then approve for anything that creates more than one node. I show the whole tree first and I wait for the typed word."

> "The tree root goes on the forbidden list in `safe-zones.md`, never the allow list. No file organizing skill may ever reach into it."

> "If the user says STOP at any time, I halt, report exactly which nodes were already created, and wait."

### Why never-delete is stronger here than in `tidy-downloads`

`tidy-downloads` is protected by instruction: it has a delete verb available and a rule telling it not to use one. This skill is protected by the tool. It reaches the client's disk through the device bridge, and the write path it uses, folder creation plus `device_commit_files`, has no delete operation and no overwrite of anything it was not handed. There is no verb to misuse.

That guarantee holds only as long as the skill stays on that path. So:

> "I never use `device_bash` to run `rm`, `rmdir`, `trash`, `shred`, or a redirect that truncates a file. The only shell command this skill runs against a client drive is `mkdir -p`, plus `mv` in approved `map` mode."

A skill that reaches for a shell to do something the file tools cannot do has left the safe path and should stop instead.

---

## The structure

One shape, always, top to bottom. Every other askOS skill assumes this shape and resolves paths against it.

```
<root>/
  _index.md                      generated registry of everything below
  _org/                          AI employee output, company-wide, not per entity
    IT/ RES/ OPS/ MKT/ SLE/ SOC/ ADM/ LDR/     the 8 department codes
  <ENTITY>/                      e.g. ASK
    _meta.md
    _shared/  brand-assets/ contracts/ finance/ legal/
    brands/
      <brand-slug>/              single-brand entities use the entity slug
        _meta.md
        _shared/  brand-assets/ style-guide/
        products/
          <product-slug>/
            _meta.md             product_class, ticket_prefix, freedcamp_project_id
            _shared/  delivery/ raw-media/ docs/
            offers/
              <offer-slug>/
                _meta.md         price, guarantee, dates, status
                _shared/  conversion/ sales-assets/
                campaigns/
                  <campaign-slug>/
                    _meta.md     channel, dates, budget, status
                    creative/ copy/ reports/
```

`<root>` is recorded once, in `_askos/state.md`, as `scaffold_root`. Never hardcode a path in a mode file and never ask the user for the root twice. `init` mode sets it; every other mode reads it and stops if it is null.

### Slugs

Lowercase, hyphens, no spaces, no dates unless the date is the name. The entity segment is the uppercase three-letter code; every segment below it is a lowercase slug.

Keep slugs short. A full campaign path is about ten segments deep before the first real file, so `q3-fb` beats `q3-2026-facebook-cold-traffic`. The long version belongs in the `_meta.md`, where it is readable and searchable, not in a path that some tool will truncate.

---

## The four design decisions

State these when a client asks why the tree looks the way it does. They are decisions, not accidents, and each one was taken against a cheaper alternative.

**1. Single-brand entities still get a brand level, named with the entity slug.**

`ASK/brands/ask/` looks redundant, because it is. The alternative is worse: special-casing the missing level would force every other skill in askOS to handle two path shapes and to decide, at runtime, which one it is looking at. Twenty-seven skills each carrying a branch is a much larger cost than one repeated slug. One shape always.

**2. The plural container folders stay.**

`brands/`, `products/`, `offers/`, `campaigns/` could all be dropped, since nesting already implies the relationship. That would save four path segments. It would also mean that a folder handed to you out of context is unreadable: you cannot tell whether `ASK/apex/` is a brand or a product without walking back up. The containers are what make any single path self-describing. Pay for them with short slugs instead.

**3. Workforce output lives at `_org/` at the root, not per entity.**

The department structure is one company-wide org chart. An AI employee in Marketing serves every entity, so it should exist once and file once. Per-entity department folders would create eight empty shells under every entity and split one agent's output across sixteen places.

The eight department codes are `IT`, `RES`, `OPS`, `MKT`, `SLE`, `SOC`, `ADM`, `LDR`. Team subfolders below them are created on demand by the `wf-*` skills, not by `init`.

**4. Every node carries a `_meta.md`, and it is generated from the Supabase row.**

This is what makes the tree queryable rather than only browsable. Without it you can walk the folders; with it you can answer "which offers are paused" by reading files.

The direction matters. A `_meta.md` is written **from** the database row, never from an interview. If a fact is not in `companies`, `brands`, or the taxonomy, it is a hand field and the template marks it as one. Interviewing a client to fill a `_meta.md` produces a second source of truth that immediately disagrees with the first.

Stamping `freedcamp_project_id` into each product's `_meta.md` is the payoff: a Freedcamp ticket can be routed to the right folder by reading one file, with no lookup table and no configuration anywhere.

---

## Modes

| Mode | What it does | Runs |
|---|---|---|
| `init` | One time. Sets the root, creates `_index.md` and `_org/`, adds the root to the forbidden list. | Interactive only |
| `entity` | Creates one entity branch from the company row, including the brands and products already recorded. | Interactive only |
| `offer` | Adds one offer node under an existing product. | Interactive only |
| `campaign` | Adds one campaign node under an existing offer. | Interactive only |
| `map` | Reads a folder the client already keeps files in and proposes how to fold it into the tree. Proposes only. | Interactive only |
| `audit` | Finds drift between the tree and `brain/business.md`. Reports, never fixes. | Interactive **and** headless |

The work lives in `modes/<mode>.md`. Read only the one you are running.

**`audit` is the only mode that can run headless.** The other five either ask a question or write structure, and per `lib/multica.md` a skill that opens with a gate and fires on a schedule evaporates without logging anything the client will see. If a scheduled task asks for any mode other than `audit`, run `audit` and say in the report that the requested mode needs a person.

---

## Choosing a mode

Do not present a menu. Read the state and name the one mode that fits, then ask.

1. `scaffold_root` is null in `_askos/state.md`. Only `init` is possible.
2. The root exists but the resolved company has no `<ENTITY>/` folder. That is `entity`.
3. The user named a thing to add. An offer under a product is `offer`; a campaign under an offer is `campaign`.
4. The user pointed at an existing pile of files. That is `map`.
5. Everything is built and the user wants to know whether it is still true. That is `audit`.

One question at a time, and the answer word in bold:

> "The tree root is not set yet, so nothing else can run. `init` asks you for one folder path, creates the registry and the eight department folders inside it, and puts that folder on the do-not-touch list so no cleanup skill can ever reach into your contracts.
>
> Type **init** to start."

---

## What this skill does not do

- It does not fill in `brain/business.md`. That is `onboard`, dispatched by `context`.
- It does not create `companies` or `brands` rows. That is `provision` and `brand`. If a node has no row, `scaffold` reports the gap and names the skill that fixes it.
- It does not create Freedcamp projects or Drive folders for provisioning. Those are the identifiers in `provision` step 06 and step 07. This skill reads them and stamps them.
- It does not file work product. Skills file their own output per `lib/output-contract.md`; this skill only guarantees the folder is there.

---

## Log

Every mode appends one line to `brain/memory.md` recording the mode, the root, the count of nodes created, and the count skipped because they already existed. Then run the archive check per `lib/archive-rule.md`.

After any write to `companies` or `brands`, refresh the `brain/` projection per the table in `lib/supabase.md` and leave the projection marker in place.

## Tone

Plain English. "Folder," not "node," when talking to the client. "Your drive," not "the device bridge." Say what will be created before creating it, in the client's words, and count it: "four folders under ASK" is a fact they can check, "scaffolding the entity" is not.
