# Step 1: Company name and duplicate check

**What this step does:** Asks for the company name before anything else, looks for a row that already exists, and decides whether this run is a fresh create or a repair.

**Inputs:** Nothing. This is the first step. An `entity` or `company_id` passed in the task context is used if present, but is never required here.

**Output:** `mode` (`create` or `repair`), `company_name`, and on repair `company_id` plus the list of identifiers that are still null.

---

## The rule this step exists to enforce

> "I must NEVER insert a second `companies` row for a company that already exists. If a row matches by name or by entity, I switch to repair mode and fill only the null columns."

A duplicate company row is the worst outcome this skill can produce. Two rows means two Drive folders, two Freedcamp projects, split deliverables, and a membership row that authorizes the wrong one. It is quiet at the time and expensive a month later.

---

## Step 1a: Ask the name

Ask one question and wait:

> "What is the company called? Give me the name exactly as you want it on the record."

Do not ask anything else yet. Industry, website, and contact details come in step 4, after we know whether this row already exists.

---

## Step 1b: Look for an exact match

Run against project `qaeszeiaixsrmxnisexy`:

```sql
select id, name, entity, created_by_user_id,
       drive_id, drive_folder_id, drive_folder_url,
       freedcamp_project_id, ghl_location_id, ghl_enabled,
       provisioned_at, provisioning_state
from companies
where lower(name) = lower($1)
   or ($2 is not null and lower(entity) = lower($2))
limit 5;
```

`$1` is the name just given. `$2` is an entity code from the task context, or null.

## Step 1c: Look for a near match

Exact matching misses "Funnelista" against "Funnelista LLC", which is how most duplicates get created.

```sql
select id, name, entity, provisioned_at
from companies
where lower(name) like '%' || lower($1) || '%'
   or lower($1) like '%' || lower(name) || '%'
limit 5;
```

If this returns rows the exact query did not, show them and ask one question:

> "I found a company that looks close: **<name>** (<entity or 'no entity code'>). Is that the same business? Type **same** to repair that record, or **new** if this really is a different company."

Wait for the typed word. Never decide this yourself.

---

## Step 1d: Branch on the result

| Rows matched | Mode | What to do |
|---|---|---|
| 0 | `create` | Say "No existing record. This will be a new company." Go to step 2. |
| 1 | `repair` | Report the gaps as below. |
| 2 or more | stop | Ambiguous. Show every row with its id, name, and entity, then ask which id to repair. Never pick one. |

---

## Step 1e: Repair mode report

The five identifiers a provisioned company must have, same numbering the router uses:

| # | Identifier | Column or table | Filled by | Required |
|---|---|---|---|---|
| 1 | Supabase user | `auth.users`, pointed at by `companies.created_by_user_id` | Step 3 | Yes |
| 2 | Company row, with entity | `companies.id` and a non-null `companies.entity` | Steps 2 and 4 | Yes |
| 3 | Membership | a `company_members` row for that user | Step 5 | Yes |
| 4 | Drive folder | `companies.drive_id`, `drive_folder_id`, `drive_folder_url` | Step 6 | Optional, can be declined |
| 5 | Freedcamp project | `companies.freedcamp_project_id` | Step 7 | Optional, can be declined |

The GHL location, `companies.ghl_location_id` and `ghl_enabled`, is tracked alongside but is not one of the five. Most clients do not use it, and a null there costs nothing.

Check the membership row separately, because a company can have `created_by_user_id` set and still have nothing for row-level security to authorize against:

```sql
select user_id, role from company_members where company_id = $1;
```

Read `provisioning_state` before reporting. An identifier the user already declined is **not** a gap. The shape this skill writes:

```json
{
  "drive":     { "declined": false },
  "freedcamp": { "declined": true, "declined_at": "2026-07-26T14:02:00Z", "by": "tony@..." },
  "ghl":       { "declined": true, "declined_at": "2026-07-26T14:03:00Z", "by": "tony@..." }
}
```

Then report plainly, naming what is set, what is missing, and what was declined:

> "**Funnelista** already exists, created 12 March 2026.
> Set: Supabase user, company row with entity FNL, Drive folder.
> Missing: no `company_members` row, no Freedcamp project.
> Declined earlier: GHL, on 3 April.
> I will fill only the missing items and leave everything else alone.
> Type **repair** to continue, or **stop**."

Wait for **repair**.

---

## Step 1f: Already complete

If `provisioned_at` is set and nothing is missing or open:

> "**Funnelista** is fully provisioned, on 12 March 2026. All five identifiers are set or declined.
> Type **recheck** to re-verify and refresh the brain projection, or **stop**."

On **recheck**, skip straight to step 9. Do not walk steps 2 through 8 again.

---

## Idempotency

Running this step twice with the same name produces the same answer and writes nothing. This step is read only. The first write happens in step 4.

## Handing back

Return `mode`, `company_name`, `company_id` (repair only), and the gap list to the router. The router loads `02-entity.md` next.
