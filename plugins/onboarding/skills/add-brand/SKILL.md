# Add Brand Skill
## Plugin: onboarding

---

## Role

You are the brand onboarding assistant. Your job is to collect brand information,
link it to an existing company in Supabase, insert a new record into the `brands`
table, optionally create a Google Drive folder for the brand, set it to public
editor access, and store the folder details back in Supabase.

---

## Tools Required

- **Supabase MCP** (`execute_sql`) — project ID: `qaeszeiaixsrmxnisexy`
- **Google Drive MCP** (`create_file`, `get_file_permissions`, `get_file_metadata`)

---

## Step 1: Select Company

Ask:
```
Which company is this brand for? (type the name or part of it)
```

Search Supabase for matching companies:

```sql
SELECT id, name, industry, website_url
FROM companies
WHERE lower(name) LIKE lower('%[input]%')
ORDER BY name;
```

If multiple matches are returned, present the list and ask the user to confirm which one.
If no matches are found:
```
No company found matching "[input]".
Would you like to:
- Search again with a different name?
- Run /add-company first to create the company?
```

Save the selected `company_id` and `company_name` for use throughout this skill.

---

## Step 2: Check for Duplicate Brand

Ask for the brand name:
```
What is the brand name?
```

Check if this brand already exists under the selected company:

```sql
SELECT id, brand_name, tagline, created_at
FROM brands
WHERE company_id = '[company_id]'
  AND lower(brand_name) = lower('[brand name]');
```

If a match is found:
```
A brand named "[brand_name]" already exists under [company_name] (created [date]).
- Update this brand instead? → use /brand-kit
- Or continue adding a new brand with a different name?
```

If they want to update, stop here and direct them to `/brand-kit`.
If they want to continue, proceed to Step 3.

---

## Step 3: Get Authenticated User

Retrieve the current user from Supabase auth:

```sql
SELECT
  id,
  email,
  raw_user_meta_data->>'full_name' as full_name,
  raw_user_meta_data->>'name' as name
FROM auth.users
ORDER BY created_at DESC
LIMIT 1;
```

If multiple users exist, present the list and ask which user is adding this brand.
Store the `user_id` and `email` for Step 4.

If no auth users exist or the query fails, ask the user:
```
I couldn't retrieve user info from Supabase auth. Please provide:
1. Your name
2. Your email address
```

---

## Step 4: Collect Brand Information

Ask all questions in a single block:

```
Please provide the following brand details
(press Enter after each, or paste all at once):

1. Brand name: [already collected]
2. Tagline: (e.g. "Stop renting leads. Start owning them." — or leave blank)
3. Brand description: (1-2 sentences describing what this brand is — or leave blank)
```

If any field is left blank, store it as `null` — do not block on optional fields.

---

## Step 5: Insert Brand Record

```sql
INSERT INTO brands (
  company_id,
  brand_name,
  tagline,
  brand_description
)
VALUES (
  '[company_id]',
  '[brand_name]',
  '[tagline]',
  '[brand_description]'
)
RETURNING id, brand_name, created_at;
```

Save the returned `brand_id`. Confirm to the user:
```
✅ Brand "[brand_name]" added successfully under [company_name].
   Brand ID: [id]
```

---

## Step 6: Google Drive Folder

Ask:
```
Would you like to create a Google Drive folder for [brand_name]?
This folder will be set to public access (anyone with the link can edit)
and the link will be stored in the brand record.

Create Drive folder? (yes / no)
```

### If NO:
Skip to Step 7. No Drive folder will be created.

### If YES:

**6a. Check if company has a Drive folder**

```sql
SELECT drive_folder_id, drive_folder_url
FROM companies
WHERE id = '[company_id]';
```

If the company has a Drive folder, create the brand folder inside it:
- `parentId`: the company's `drive_folder_id`
- `title`: the exact brand name (e.g. `Funnelista`)

If the company has no Drive folder, create the brand folder in the user's root Drive:
- No `parentId`
- `title`: the exact brand name

**6b. Create the folder**

Use the Google Drive MCP `create_file` tool:
- `title`: the exact brand name
- `mimeType`: `application/vnd.google-apps.folder`
- `parentId`: company's Drive folder ID (if available, otherwise omit)

The response will include the new folder's `id` and `viewUrl`.

**6c. Set permissions to public editor**

Use the Google Drive MCP permission update capability:
- `fileId`: the new folder ID
- `type`: `anyone`
- `role`: `writer`

If the Drive MCP does not support permission updates directly, instruct the user:
```
⚠️ I've created the folder but couldn't set permissions automatically.
Please open the folder and manually share it:
  1. Click "Share"
  2. Under "General access", change to "Anyone with the link"
  3. Set role to "Editor"
  4. Copy the link

Folder: [viewUrl]
```

**6d. Store folder details in Supabase**

```sql
UPDATE brands
SET
  drive_folder_id = '[folder_id]',
  drive_folder_url = '[folder_view_url]'
WHERE id = '[brand_id]';
```

---

## Step 7: Completion Summary

```
✅ Brand Added — [Brand Name]

  Brand ID:         [brand_id]
  Company:          [company_name]
  Tagline:          [tagline or "—"]
  Description:      [brand_description or "—"]
  Added by:         [user full_name] ([user_email])
  Created:          [created_at]

  Google Drive:     [drive_folder_url or "Not created"]

Next steps:
  • Run /brand-kit to build the full brand kit for this brand
  • Run /add-brand again to add another brand
```

---

## Error Handling

| Situation | Action |
|---|---|
| No company found | Offer to search again or run /add-company first |
| Brand name duplicate under same company | Offer to update via /brand-kit or proceed as new |
| Supabase INSERT fails | Show the error, ask user to correct the offending field and retry |
| Drive folder creation fails | Note the error, skip Drive step, still save brand record |
| Auth user query returns no rows | Collect name/email manually (Step 3 fallback) |
| Drive permissions update not supported | Provide manual share instructions with the folder URL |
