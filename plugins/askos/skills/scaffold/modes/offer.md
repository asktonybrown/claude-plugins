# Mode: offer

**Adds one offer node under an existing product**, with its `_shared/`, `conversion/`, and `sales-assets/` folders and the empty `campaigns/` container that `campaign` mode fills later.

Interactive only. See `lib/multica.md`.

Read `SKILL.md` first, including the tree diagram and the four design decisions. This file assumes both.

An offer is the priced thing. A product is what you make; an offer is the version of it someone can buy this quarter, at a price, with a guarantee and a window. The same product can carry several offers over time, which is exactly why the offer level exists rather than putting the price on the product.

---

## Step 1: Preconditions

Read `scaffold_root` from `_askos/state.md`. If it is null, stop and point at **init**.

Resolve the company per `lib/supabase.md`, then run the membership check.

## Step 2: Find the product, asking at most two questions

An offer needs a full parent path: `<ENTITY>/brands/<brand>/products/<product>/`.

If the user named the product and exactly one product node in the tree matches, use it and say which one you picked. If several match, ask once, listing them by path:

> "Two products match `content`. Which one?
>
> `SCM/brands/scm/products/content-vsl`
> `ASK/brands/ask/products/ai-content-creation`"

If the product node does not exist, do not create it here. This mode adds one node; creating the product, the brand, and the entity above it is `entity` mode's job, and doing it silently here would skip the plan gate that a multi-node create is supposed to have.

> "There is no folder for that product yet. **entity** builds the branch from your company record, including this product, and then this mode adds the offer on top. Type **entity** to do that first."

## Step 3: Read what the database already knows

Offers are recorded in `brain/business.md`, in the Offers by product class table: offer name, what it does, price, and status. Read that row if it exists and treat every field in it as generated.

Anything not in that table is a hand field: guarantee, open date, close date, funnel URL. Ask for those only if the client volunteers them, and never block the folder on them. A `~~placeholder` in `_meta.md` is an honest empty; a guessed guarantee is a lie that a sales page will one day quote.

**Never interview a client to fill a generated field.** If the price is in `brain/business.md`, use it. If it is not, the fix is to put it in `brain/business.md` and re-run, not to type it into a `_meta.md` that no other skill reads.

## Step 4: Name and slug

Ask for the offer name if you do not have it, in one question. Then propose the slug and show both:

> "Offer name: `ASK Framework 6 Week Cohort, Spring 2026`.
> Slug: `ask-framework-spring`.
>
> Short on purpose. The full name goes in the file inside; the slug is the folder, and the campaign paths below it are already about ten segments deep."

If the client wants a different slug, take it and re-check it against the rules: lowercase, hyphens, no spaces, no dates unless the date is the name.

## Step 5: Check for a collision

List the product's `offers/` folder. If the slug is already there, do not create and do not append a suffix:

> "`offers/ask-framework-spring` already exists, created 4 March. I have not touched it. If this is a different offer it needs a different slug; if it is the same one, there is nothing to do."

An auto-suffixed `ask-framework-spring-2` is how two folders for one offer get created and half the assets end up in each.

## Step 6: Create

One node, so no plan gate. Show the exact path, then create it in the same turn:

> "Creating `ASK/brands/ask/products/ask-framework/offers/ask-framework-spring/`, plus `_shared/`, `conversion/`, `sales-assets/`, and an empty `campaigns/`."

1. `mkdir -p` for the offer node and its four subfolders, through `device_bash`. One command.
2. Generate `_meta.md` from `templates/_meta-offer.md`: fill the generated fields from `brain/business.md` and the parent chain, leave hand fields as `~~placeholder`.
3. Send it across with `device_commit_files`.
4. Verify the folder lists.

`campaigns/` is created empty, on purpose. The container is what makes the path self-describing later, per design decision 2, and an empty container is also the honest answer to "how many campaigns has this offer had."

## Step 7: What goes in `conversion/`

Say this once, when the folder is new, because it is the folder clients most often fill with the wrong thing:

> "`conversion/` is for the numbers: opt-in rates, cart stats, refund counts, anything that tells you whether the offer worked. `sales-assets/` is for the things you send people. Keeping them apart is what lets a later audit compare two offers without opening every file."

## Step 8: Update the registry

Rewrite `_index.md` at the root with the new offer count for that entity and a fresh `Last indexed` timestamp.

## Step 9: Report and name the next action

> "Offer folder created. Price and status came from `brain/business.md`; guarantee and the open and close dates are still blank in `_meta.md`, which is fine until you know them.
>
> Next is **campaign** when you are ready to run traffic at it. That adds one campaign under this offer with `creative/`, `copy/`, and `reports/`."

## Step 10: Log

Append one line to `brain/memory.md`: mode, the full offer path, and whether the price was found or left blank. Then run the archive check per `lib/archive-rule.md`.

---

## Failure modes

| What happens | What you do |
|---|---|
| `scaffold_root` null | Stop. Point at **init**. |
| Product node does not exist | Stop. Point at **entity**. Never create the parent chain here. |
| Several products match the name | Ask once, listing full paths. |
| Slug already exists | Stop. Never auto-suffix. |
| Price not in `brain/business.md` | Leave the field as `~~placeholder`. Never ask the client to fill a generated field. |
| Folder create fails | Report the path and the reason. Create nothing else. |
