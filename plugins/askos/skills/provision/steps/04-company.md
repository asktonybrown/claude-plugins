# Step 4: The company row

**What this step does:** Collects the rest of the company details and writes the `companies` row, with the entity code from step 2 and the owner user id from step 3 both set at insert time rather than patched in later.

**Inputs:** `company_name`, `entity`, `user_id`, `user_email`, `mode`, and `company_id` when in repair mode.

**Output:** `company_id` (uuid). Every step after this one depends on it.

---

## Step 4a: Collect the details

Four questions, one at a time. Every one is optional; accept **skip** for any of them and write null.

1. > "What industry is **Funnelista** in? One or two words. Type **skip** if it does not fit a category."
2. > "What is the website? Full URL. Type **skip** if there is not one yet."
3. > "Is <name from step 3> also the main point of contact, or is that someone else? Type **same**, or give me the other person's name and email."
4. > "Anything I should note on the record? One or two lines. Type **skip**."

Do not ask for the Drive folder, the Freedcamp project, or the GHL location here. Those are steps 6, 7, and 8, and each has its own decline path.

## Step 4b: Write the row, create mode

```sql
insert into companies
  (name, entity, industry, website_url,
   primary_contact_name, primary_contact_email,
   created_by_user_id, created_by_email,
   notes, provisioning_state)
values
  ($1, upper($2), $3, $4,
   $5, $6,
   $7, $8,
   $9, jsonb_build_object('started_at', now(), 'last_step', '04'))
on conflict (entity) where entity is not null do update
  set name                  = coalesce(companies.name, excluded.name),
      industry              = coalesce(companies.industry, excluded.industry),
      website_url           = coalesce(companies.website_url, excluded.website_url),
      primary_contact_name  = coalesce(companies.primary_contact_name, excluded.primary_contact_name),
      primary_contact_email = coalesce(companies.primary_contact_email, excluded.primary_contact_email),
      created_by_user_id    = coalesce(companies.created_by_user_id, excluded.created_by_user_id),
      created_by_email      = coalesce(companies.created_by_email, excluded.created_by_email),
      notes                 = coalesce(companies.notes, excluded.notes),
      updated_at            = now()
returning id, name, entity, created_by_user_id;
```

Two things make this safe to re-run.

**The conflict target.** `on conflict (entity) where entity is not null` matches the partial unique index created by `migrations/001-provision.sql`. If that migration has not been applied, this statement errors with "no unique or exclusion constraint matching the ON CONFLICT specification". That is the correct failure: stop and say the migration needs to run first, do not fall back to a plain insert.

**The coalesce on every column.** On a conflict, existing values win. A second run can only fill nulls, never overwrite an answer somebody already gave.

## Step 4c: Write the row, repair mode

When step 1 handed back a `company_id`, update by id and fill only nulls:

```sql
update companies set
  entity                = coalesce(entity, upper($2)),
  industry              = coalesce(industry, $3),
  website_url           = coalesce(website_url, $4),
  primary_contact_name  = coalesce(primary_contact_name, $5),
  primary_contact_email = coalesce(primary_contact_email, $6),
  created_by_user_id    = coalesce(created_by_user_id, $7),
  created_by_email      = coalesce(created_by_email, $8),
  notes                 = coalesce(notes, $9),
  provisioning_state    = provisioning_state || jsonb_build_object('last_step', '04'),
  updated_at            = now()
where id = $1
returning id, name, entity, created_by_user_id;
```

Never use a bare `set column = $n` in repair mode. That is how a repair run quietly wipes a value the client gave three months ago.

## Step 4d: Confirm

Read the returned row and check three things before moving on:

- `entity` matches what step 2 agreed
- `created_by_user_id` matches what step 3 returned
- exactly one row came back

If `created_by_user_id` came back as some other uuid, the row already had an owner. Say so and do not overwrite it:

> "This record already had owner `4a91...`, which is not the user from step 3. I left it alone. Step 5 can still add <email> as a member with their own role."

Then report:

> "Company row written. Id `c3f0...`, entity **FNL**, owner <email>."

---

## Idempotency

Both statements are safe to run any number of times. The insert converges on one row per entity code; the update fills nulls and touches nothing else. Neither ever produces a second row.

## Handing back

Return `company_id` to the router. The router loads `05-members.md` next.
