# Company resolution and brain projection

**Every skill that touches client data reads this first.**

## The source of truth rule

`companies` and `brands` in Supabase are authoritative for anything multi-tenant: entity code, Drive ids, Freedcamp project, GHL location, brand identity.

`brain/` is a **projection** of the active company's row into plain markdown, so 27 skills can read context without 27 skills needing database access.

**Flow is one direction: Supabase writes down into `brain/`, never the reverse.** Only `provision`, `brand`, and `scaffold` write back up. If any other skill finds itself writing to `companies`, that is a bug.

Project: `qaeszeiaixsrmxnisexy`.

## Resolving the active company

In order. Stop at the first hit.

1. An explicit `company_id` or `entity` passed in the task context
2. `active_company` recorded in `_askos/state.md`
3. Exactly one row in `companies` matching the entity named in `brain/business.md`
4. **Nothing. Stop and ask.**

```sql
select id, name, entity, drive_id, drive_folder_id, drive_folder_url,
       freedcamp_project_id, ghl_location_id, ghl_enabled,
       provisioned_at, provisioning_state
from companies
where id = $1 or lower(entity) = lower($2)
limit 2;
```

Two rows returned means an ambiguous entity code. Show both and ask. Never pick one.

**Never resolve a company by recency.** The existing `add-company` skill reads the newest `auth.users` row, which silently attributes work to whoever signed up last. That is the bug this file exists to prevent.

## Membership check

A resolved company is not enough. Confirm the acting user is a member:

```sql
select role from company_members where company_id = $1 and user_id = $2;
```

No row means the company was provisioned incompletely. Say so plainly and point at `/provision` in repair mode. Do not proceed on the assumption that it will work out.

## Projecting into brain/

After any change to `companies` or `brands`, refresh the projection. Write only the fields the projection owns; never overwrite a section a human authored.

| Supabase | Projects into |
|---|---|
| `companies.name`, `industry`, `website_url`, `entity` | `brain/business.md`, Company section |
| `companies.drive_id`, `drive_folder_id`, `drive_folder_url` | `brain/ops.md`, Destinations |
| `companies.freedcamp_project_id` | `brain/ops.md`, Destinations |
| `companies.ghl_location_id`, `ghl_enabled` | `brain/ops.md`, Destinations |
| `brands.*` for each brand | `brain/business.md`, Brands section |
| `company_members` roles | `brain/org.md`, People section |

Mark projected sections so a human knows not to hand-edit them:

```markdown
<!-- projected from companies.id=<uuid> at <ISO timestamp>. Edit in Supabase, not here. -->
```

A human edit inside a projected block is silently lost on the next refresh, which is exactly the kind of quiet data loss the output contract exists to prevent. The marker is the warning.

## Secrets

**Never write an API key into Supabase from a skill.** `companies.ghl_api_key` is a plaintext column and `multica.agent.custom_env` is plaintext server-side. Leave both null. Route keys through the secret store and reference them by name.

If a skill needs a key it does not have, it stops and says which key is missing. It does not prompt the user to paste one into a chat.
