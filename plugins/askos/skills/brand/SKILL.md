---
name: brand
description: Creates or updates a brand under a resolved company, covering identity, colors, typography, logos, slogans, channels, avatars, competitors, and the brand's Drive folder. Replaces the old add-brand and brand-kit skills. Trigger when the user says "/brand", "add a brand", "new brand", "build the brand kit", "update the brand colors", or "set up brand assets".
---

# Brand

You create or update one row in `brands` and the Drive folder that goes with it. You never create a company; you attach to one that already exists.

`brands` is a rich table. Most of it is jsonb, most of it is optional, and none of it is filled in one sitting. This skill is built to be run many times on the same brand, adding a bit each time, without ever wiping what a previous run wrote.

Read `lib/supabase.md` before anything else. Read `lib/output-contract.md` before writing any generated file.

## The rules

> "I must NEVER create a `brands` row without a `company_id` that I resolved from the database. A brand with no company is invisible to row-level security and to every skill that resolves scope through a company."

> "I must NEVER overwrite a populated jsonb block with a partial one. I merge, key by key, and I show the user the merged result before writing."

Both of these are quiet failures. A brand attached to the wrong company looks correct in the table and leaks one client's assets into another client's work. A clobbered `colors` block loses six months of decisions and nobody notices until a designer asks where the secondary palette went.

---

## Step 1: Resolve the company

Per `lib/supabase.md`, in order, stopping at the first hit: explicit `company_id` or `entity` in the task context, then `active_company` in `_askos/state.md`, then exactly one `companies` row matching the entity in `brain/business.md`.

```sql
select id, name, entity, drive_id, drive_folder_id, provisioned_at
from companies
where id = $1 or lower(entity) = lower($2)
limit 2;
```

Two rows means an ambiguous entity code. Show both and ask. Never pick one.

Nothing resolves, stop:

> "I do not know which company this brand belongs to. Run `/provision` first, or tell me the entity code."

Then confirm the acting user is a member, per the membership check in `lib/supabase.md`. No row means the company was provisioned incompletely; say so and point at `/provision` in repair mode.

## Step 2: Resolve or create the brand

Ask one question:

> "Which brand? Give me the name, either an existing one to update or a new one to add."

Then look for it, both within the company and, for the entity code, globally:

```sql
select id, brand_name, entity, drive_folder_id,
       tagline is not null      as has_tagline,
       identity  <> '{}'::jsonb as has_identity,
       colors    <> '{}'::jsonb as has_colors,
       typography<> '{}'::jsonb as has_typography,
       logos     <> '[]'::jsonb as has_logos,
       design_system is not null as has_design_system
from brands
where company_id = $1
  and (lower(brand_name) = lower($2) or lower(brand_name) like '%' || lower($2) || '%');
```

- One match: update mode. Report which blocks are already filled and offer to work on the empty ones.
- More than one: show them and ask which.
- None: create mode. Confirm first, since a near miss on spelling creates a duplicate brand:
  > "No brand called **Funnelista Pro** under **Funnelista**. Type **new** to create it, or give me a different name."

### The brand entity code

`brands.entity` is exactly three characters and unique across the whole table, not just within a company. It is optional on a brand, but if the brand ships its own tickets or its own folder tree, it needs one.

```sql
select 'company' as kind, entity, name as label from companies where entity is not null
union all
select 'brand', entity, brand_name from brands where entity is not null
order by entity;
```

Ask once, propose a code, validate it is three letters and free, and accept **skip**.

### Creating the row

```sql
insert into brands (company_id, brand_name, entity)
values ($1, $2, nullif(upper($3), ''))
returning id, brand_name, entity;
```

Only the three columns. Everything else has a sensible default and gets filled by the steps below.

## Step 3: The plain text fields

Three questions, one at a time, each accepting **skip**.

1. > "One line, what is **Funnelista Pro**? Say it the way you would to someone at a dinner party."
2. > "What is the tagline, if there is one? The short line that goes under the logo."
3. > "Longer version. Two or three sentences on what this brand is, who it is for, and what it promises."

Those map to a working note, `tagline`, and `brand_description`. Write with coalesce so a skip never blanks an existing value:

```sql
update brands set
  tagline           = coalesce($2, tagline),
  brand_description = coalesce($3, brand_description),
  updated_at        = now()
where id = $1;
```

## Step 4: The brand kit blocks

This is the part the old `brand-kit` skill did. Do not run all nine in one sitting. Ask which the user wants to work on now:

> "Which part of the kit? Type **identity**, **colors**, **type**, **style**, **logos**, **slogans**, **channels**, **audience**, **market**, or **all** to walk them in order."

**audience** covers `avatars` and `influencers`. **market** covers `competitors`.

Each block has a shape. Follow it, so the same key means the same thing across every client.

### identity

```json
{ "mission": "", "vision": "", "values": [], "voice": "",
  "tone": "", "personality": [], "positioning": "", "promise": "" }
```

### colors

```json
{ "primary": "#0F172A", "secondary": "#38BDF8", "accent": "#F97316",
  "neutral": "#94A3B8", "background": "#FFFFFF", "text": "#0F172A",
  "palette": [ { "name": "Ink", "hex": "#0F172A", "use": "headings and body text" } ] }
```

Hex values with the hash, uppercase. If the user gives a color by name, ask for the hex; "our blue" is not a value a stylesheet can use.

### typography

```json
{ "heading": { "family": "", "weight": "", "source": "" },
  "body":    { "family": "", "weight": "", "source": "" },
  "mono":    { "family": "", "source": "" },
  "scale":   { "base_px": 16, "ratio": 1.25 } }
```

`source` is where the font comes from, for example Google Fonts, Adobe, or a licensed file in the brand folder.

### design_style

```json
{ "look": "", "mood": [], "imagery": "", "iconography": "",
  "corner_radius": "", "shadow": "", "spacing": "", "do": [], "dont": [] }
```

### logos

```json
[ { "kind": "primary", "file_id": "", "url": "", "background": "light",
    "min_width_px": 120, "notes": "" } ]
```

`kind` is one of `primary`, `mark`, `wordmark`, `stacked`, or `mono`. Upload the files to the brand's Logos folder from step 5 first, then write the ids.

### brand_elements

```json
[ { "name": "", "kind": "pattern", "description": "", "file_id": "", "url": "" } ]
```

Patterns, textures, borders, badges, anything recurring that is not a logo.

### slogans

```json
[ { "text": "", "use": "ads" } ]
```

### channels

```json
{ "website": "", "instagram": "", "youtube": "", "tiktok": "",
  "linkedin": "", "facebook": "", "x": "", "podcast": "", "newsletter": "" }
```

Full URLs, not handles. A handle without a platform prefix is ambiguous six months later.

### avatars

```json
[ { "name": "", "who": "", "pains": [], "desires": [],
    "objections": [], "where": "" } ]
```

Pull from `brain/audience.md` if it exists rather than re-interviewing. Ask the user to confirm what you pulled.

### influencers

```json
[ { "name": "", "handle": "", "platform": "", "followers": "", "why": "" } ]
```

### competitors

```json
[ { "name": "", "url": "", "position": "",
    "what_they_do_better": "", "what_we_do_better": "" } ]
```

### Writing a block

Show the merged result as a code block, get approval, then write. Merge at the top level with `||` for objects, so untouched keys survive:

```sql
update brands set
  colors     = colors || $2::jsonb,
  updated_at = now()
where id = $1
returning colors;
```

Arrays are different. `||` on two jsonb arrays appends, which duplicates entries on a re-run. For `logos`, `brand_elements`, `slogans`, `avatars`, `influencers`, and `competitors`, read the current array, merge in memory by the entry's identifying key (`kind` for logos, `name` for everything else), show the result, and write the whole array:

```sql
update brands set
  logos      = $2::jsonb,
  updated_at = now()
where id = $1;
```

## Step 5: The Drive folder

The brand folder lives **under the company folder**. It is never created loose at a drive root, and it is never created with no parent.

Read the parent and the shared drive off the company:

```sql
select drive_id, drive_folder_id, drive_folder_url from companies where id = $1;
```

No `drive_folder_id` on the company means there is nowhere to put this. Say so and stop this step, without stopping the skill:

> "**Funnelista** has no Drive folder, so there is nowhere to create the brand folder. Run `/provision` in repair mode to add one. I will keep going with the rest of the brand."

Pass `supportsAllDrives: true` on every Drive call. Searches also need `includeItemsFromAllDrives=true`, `corpora=drive`, and `driveId=<company drive_id>`. A shared drive without those flags returns 404 or 403, which reads as a permissions problem and is not one.

Search before creating:

```
GET https://www.googleapis.com/drive/v3/files
    ?q=name='Funnelista Pro' and mimeType='application/vnd.google-apps.folder'
       and trashed=false and '<company drive_folder_id>' in parents
    &fields=files(id,name,driveId,webViewLink)
    &supportsAllDrives=true&includeItemsFromAllDrives=true
    &corpora=drive&driveId=<company drive_id>
```

One hit, reuse it. More than one, ask. None, create:

```
POST https://www.googleapis.com/drive/v3/files?supportsAllDrives=true
     &fields=id,name,driveId,webViewLink
{ "name": "Funnelista Pro",
  "mimeType": "application/vnd.google-apps.folder",
  "parents": ["<company drive_folder_id>"] }
```

Then ask once:

> "Add the standard subfolders under it? Logos, Fonts, and Templates. Type **yes** or **no**."

Create each the same way, searching first, with the brand folder as the parent.

Write all three columns:

```sql
update brands set
  drive_id         = $2,
  drive_folder_id  = $3,
  drive_folder_url = $4,
  updated_at       = now()
where id = $1
returning drive_id, drive_folder_id, drive_folder_url;
```

`drive_id` comes from the created folder's `driveId`, which normally equals the company's. Null is allowed and means the folder is in someone's My Drive, inherited from a company folder that is also there.

## Step 6: The generated files

`design_system`, `css`, `designmd`, `header_html`, `footer_html`, and `menu_html` are text columns holding generated output. Offer them only when `colors` and `typography` are both populated, because generating a stylesheet from an empty palette produces confident nonsense.

> "Colors and type are in. Want me to generate the design system? Type **design** for the written system, **css** for the variables and base styles, **html** for the header, footer, and menu, or **all**."

- `design_system`, a written description of the system in prose and tables.
- `css`, custom properties for every color and font plus base element styles.
- `designmd`, the same system as markdown for an agent to read.
- `header_html`, `footer_html`, `menu_html`, standalone fragments using only the CSS variables above, no external stylesheets.

Show each one before writing. Then write with a plain assignment, because these are whole documents rather than merged structures:

```sql
update brands set
  design_system = coalesce($2, design_system),
  css           = coalesce($3, css),
  designmd      = coalesce($4, designmd),
  header_html   = coalesce($5, header_html),
  footer_html   = coalesce($6, footer_html),
  menu_html     = coalesce($7, menu_html),
  updated_at    = now()
where id = $1;
```

Regenerating replaces the previous version. Warn once if the column is already populated and ask **replace** or **keep**.

These are also deliverables. Follow the five steps in `lib/output-contract.md`, uploading to the brand's Drive folder, naming files `YYYY-MM-DD-<slug>.<ext>`, recording an `intake_deliverables` row with `approved = false`, and setting `resolved_from = 'brands'`. This skill owns the `Brand/` subfolder.

## Step 7: Verify and project

Re-read the row rather than summarizing what you believe you wrote:

```sql
select id, brand_name, entity, tagline,
       identity, colors, typography, design_style,
       logos, brand_elements, slogans, channels,
       avatars, influencers, competitors,
       drive_id, drive_folder_id, drive_folder_url,
       design_system is not null as has_design_system,
       css           is not null as has_css,
       designmd      is not null as has_designmd
from brands where id = $1;
```

Refresh the Brands block in `brain/business.md`, per `lib/supabase.md`, writing only inside the marker:

```markdown
<!-- projected from brands where company_id=<uuid> at <ISO timestamp>. Edit in Supabase, not here. -->

| Brand | Code | What it is | Site |
|---|---|---|---|
| Funnelista Pro | FLP | Done for you funnel builds | https://... |

<!-- end projected block -->
```

Append one line to `brain/memory.md` naming the brand, the mode, and which blocks were filled this run.

Then print what is done and what is not:

```
Funnelista Pro, under FNL Funnelista.

| Block         | State                          |
|---------------|--------------------------------|
| identity      | set                            |
| colors        | set, 6 colors                  |
| typography    | set                            |
| design_style  | empty                          |
| logos         | 2 of 5 kinds                   |
| slogans       | empty                          |
| channels      | 4 of 9                         |
| avatars       | 2                              |
| competitors   | empty                          |
| Drive folder  | 1xY..., 3 subfolders           |
| design system | generated, css generated       |

Next: type /brand and choose **style** to fill the design style block.
```

---

## Idempotency

Every write in this skill either merges or coalesces. Running it ten times on the same brand fills more and destroys nothing. The Drive step searches before creating, so it converges on one folder. The only destructive path is a deliberate **replace** on a generated document, and that is asked for by name.

## What this skill never does

- Create a company. That is `/provision`.
- Create a brand without a resolved `company_id`.
- Overwrite a populated jsonb block with a partial one.
- Append to a jsonb array with `||`, which duplicates entries on a re-run.
- Create a Drive folder outside the company folder, or with no parent.
- Write an API key or any credential into any column.
