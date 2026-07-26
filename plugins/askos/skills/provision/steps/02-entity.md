# Step 2: Entity code

**What this step does:** Sets the three letter entity code for the company. This is required, not optional, and the run does not continue without it.

**Inputs:** `company_name`, `mode`, and `company_id` when in repair mode.

**Output:** `entity`, a three letter uppercase code that is confirmed free across `companies` and `brands`.

---

## Why this is required

The old `add-company` skill never asked for an entity code, which is why `companies.entity` is null on 21 of 22 rows today. Everything below is broken on those rows and nobody noticed for months, because each failure looks like a different bug.

The entity code is the join key to three things:

1. **The product taxonomy.** Offers and product classes are keyed by entity, so a company with no code has no products and every routing rule falls through.
2. **The folder tree.** Drive and the local entity tree are both named `<ENTITY> <Company Name>`. Without a code, folders get named inconsistently and the destination cascade in `lib/output-contract.md` cannot match them.
3. **Ticket prefixes.** Issues are numbered `<ENTITY>-INC-001`, `<ENTITY>-TSK-014`, and so on. A null entity produces tickets with no prefix, which cannot be routed back to a client.

Say this to the user in one plain sentence, not all three points:

> "Every company needs a three letter code. It is what ties the folders, the tickets, and the product list back to this client."

---

## Step 2a: Read the current state

In repair mode, check whether the code is already set:

```sql
select entity from companies where id = $1;
```

If it is already set, do not touch it:

> "**Funnelista** already has the code **FNL**. I am leaving it. Changing an entity code after folders and tickets exist breaks both, so if it really is wrong, type **change-entity** and I will walk through what has to be renamed. Otherwise type **keep**."

Default to keeping. Only proceed to a change on the literal word **change-entity**.

## Step 2b: Read the brain

Read `brain/business.md`, Company section, and note the `Entity code` value in the projected block.

- If `brain/business.md` names a code and Supabase has none, propose that code.
- If the two disagree, stop and ask which is right. Do not silently prefer either one. A mismatch here means someone hand edited a projected block, which `lib/supabase.md` warns is lost on refresh.

## Step 2c: Get the live entity list

The list of codes in use is not a static file. It is whatever is in the database right now, across both tables:

```sql
select 'company' as kind, entity, name as label from companies where entity is not null
union all
select 'brand', entity, brand_name from brands where entity is not null
order by entity;
```

`brands.entity` is globally unique and constrained to exactly three characters, so a code taken by a brand is not available to a company either.

---

## Step 2d: Propose and confirm

Derive a candidate from the name: initials for multi word names, first three consonants otherwise. Skip anything already in the list.

Ask one question:

> "For **Funnelista** I would use **FNL**. Type **yes** to take it, or type the three letters you want instead."

Wait. Accept either **yes** or three letters.

## Step 2e: Validate

Reject and re-ask if any of these fail. Say which rule was hit, in one sentence.

| Rule | Why |
|---|---|
| Exactly three characters | `brands.entity` has a `length(entity) = 3` check; companies stay consistent with it |
| Letters A to Z only | Codes appear in folder names, ticket ids, and file paths |
| Uppercase | Stored uppercase so `lower(entity)` comparisons are predictable |
| Not already in the live list | The migration adds a unique index on `companies(entity)`; a clash aborts the insert in step 4 |

Uppercase the input yourself rather than rejecting lowercase. A user typing `fnl` means `FNL`.

On a clash, name the holder:

> "**FNL** is already taken by the brand *Funnelista Pro*. Pick another three letters."

---

## Idempotency

This step writes nothing. The code is carried forward and written by step 4, inside the same statement that creates or repairs the row. Re-running with the same name and the same answer produces the same code.

## Handing back

Return `entity` to the router. The router loads `03-user.md` next.
