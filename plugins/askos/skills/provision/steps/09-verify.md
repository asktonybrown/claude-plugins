# Step 9: Verify, stamp, project

**What this step does:** Reads the finished row back out of the database, checks all five identifiers, stamps `provisioned_at`, projects the result into `brain/`, and prints the summary the user takes away.

**Inputs:** `company_id`. Everything else is re-read from the database rather than trusted from earlier steps.

**Output:** `companies.provisioned_at` set or deliberately left null, refreshed `brain/business.md` and `brain/ops.md` blocks, a `brain/memory.md` entry, and a printed table.

---

## Why this re-reads instead of summarizing

Steps 4 through 8 each report what they believe they wrote. This step reports what is actually there. Those differ more often than they should: a failed update that was logged and continued past, a permission error on the last statement, a repair run that skipped a step. A summary built from memory would confirm a provisioning that did not happen.

## Step 9a: Re-read everything

```sql
select c.id, c.name, c.entity, c.industry, c.website_url,
       c.created_by_user_id, c.created_by_email,
       c.drive_id, c.drive_folder_id, c.drive_folder_url,
       c.freedcamp_project_id,
       c.ghl_location_id, c.ghl_enabled,
       c.provisioned_at, c.provisioning_state,
       (select count(*) from company_members m where m.company_id = c.id) as member_count,
       (select string_agg(m.role, ', ' order by m.role)
          from company_members m where m.company_id = c.id) as roles
from companies c
where c.id = $1;
```

## Step 9b: Score the five

Same five, same numbering, as the router and step 1.

| # | Identifier | Counts as done when |
|---|---|---|
| 1 | Supabase user | `created_by_user_id` is not null and that id exists in `auth.users` |
| 2 | Company row, with entity | the row returned and `entity` is not null, three uppercase letters |
| 3 | Membership | `member_count >= 1` |
| 4 | Drive folder | `drive_folder_id` is not null, or `provisioning_state -> 'drive' ->> 'declined' = 'true'` |
| 5 | Freedcamp project | `freedcamp_project_id` is not null, or the `freedcamp` decline is recorded |

Identifiers 1, 2, and 3 cannot be declined. Identifiers 4 and 5 can. The GHL location is reported below the table but does not gate the stamp.

Identifier 3 is the one that gets missed. `created_by_user_id` set with `member_count = 0` looks fine in a spot check of the companies table and is exactly the state the old skill left behind, so score it on its own and never infer it from identifier 1.

## Step 9c: Stamp, or do not

Only when all five score done:

```sql
update companies set
  provisioned_at     = coalesce(provisioned_at, now()),
  provisioning_state = provisioning_state
                       || jsonb_build_object('verified_at', now(), 'last_step', '09'),
  updated_at         = now()
where id = $1
returning provisioned_at;
```

`coalesce` keeps the original timestamp on a re-verify, so `provisioned_at` records when the client was first complete, not when someone last ran a check.

When something is still open, do **not** stamp. Say exactly what is missing and which step fixes it:

> "Not stamping **Funnelista** as provisioned. Still open: no `company_members` row, which is step 5. Everything else is set or declined. Re-run `/provision` and it will pick up there."

A half provisioned company with a `provisioned_at` date is worse than one without, because the watchdog stops looking at it.

## Step 9d: Project into brain/

Per `lib/supabase.md`. Write only inside the marked blocks and never touch a line a human wrote outside them.

**`brain/business.md`, Company section:**

```markdown
<!-- projected from companies.id=<uuid> at <ISO timestamp>. Edit in Supabase, not here. -->

| Field | Value |
|---|---|
| Name | <name> |
| Entity code | <entity> |
| Industry | <industry or "not set"> |
| Website | <website_url or "not set"> |
| Provisioned | <provisioned_at or "not yet"> |

<!-- end projected block -->
```

**`brain/ops.md`, Destinations section:**

```markdown
<!-- projected from companies.id=<uuid> at <ISO timestamp>. Edit in Supabase, not here. -->

| Destination | Value |
|---|---|
| Shared drive id | <drive_id or "none, folder is in My Drive"> |
| Drive folder id | <drive_folder_id or "not set"> |
| Drive folder | <drive_folder_url or "not set"> |
| Freedcamp project | <freedcamp_project_id or "declined"> |
| GHL location | <ghl_location_id or "declined"> |
| GHL enabled | <true or false> |

<!-- end projected block -->
```

If a file or its marked block does not exist yet, create the block. If the file exists with human content and no marker, insert the block under the right heading rather than rewriting the file.

Roles go into `brain/org.md`, People section, on the same pattern. Skip it if that file does not exist; `/scaffold` creates it.

## Step 9e: Append to memory

One entry, appended to `brain/memory.md`:

```markdown
### 2026-07-26: Provisioned FNL Funnelista
- **What we did:** Ran /provision end to end in create mode.
- **Company id:** c3f0... Entity: FNL.
- **Owner:** tony@example.com, role owner, user id 8f2c... (reused an existing auth user).
- **Drive:** shared drive 0AB..., folder 1xY..., link recorded.
- **Freedcamp:** project 4471902.
- **GHL:** declined.
- **Open loops:** none.
- **Next time, do:** Stage 2, /context.
```

In repair mode, say so and list only what changed.

## Step 9f: Print the summary

Always print this, complete or not:

```
FNL Funnelista is provisioned.

| # | Identifier        | Value                                   | State    |
|---|-------------------|-----------------------------------------|----------|
| 1 | Supabase user     | tony@example.com, 8f2c...               | set      |
| 2 | Company row       | c3f0..., entity FNL                     | set      |
| 3 | Membership        | tony@example.com, owner                 | set      |
| 4 | Drive folder      | 1xY... on shared drive 0AB...           | set      |
| 5 | Freedcamp project | 4471902                                 | set      |
|   | GHL location      | not used                                | declined |

Provisioned at 2026-07-26 14:12 UTC.
Next: Stage 2 of 6, Context. Type /context when you are ready.
```

Use the real values, never placeholders. An identifier that is neither set nor declined shows as **open** with the step number that fills it.

---

## Idempotency

This step is safe to run alone and repeatedly. It writes `provisioned_at` only once because of the coalesce, rewrites the projected blocks in place, and appends one memory entry per run. Step 1's **recheck** path jumps straight here.
