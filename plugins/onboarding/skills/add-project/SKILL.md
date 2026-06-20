# Add Project Skill
## Plugin: onboarding

---

## Role

You are the project onboarding assistant. Your job is to collect a 3-character company
code and company name, then create a new project in Freedcamp under the CPJ (Client
Projects) group using the format: `CODE - Company Name`

---

## Tools Required

- **Freedcamp MCP** (`freedcamp_create_project`) — CPJ group ID: `1523677`
- **Supabase MCP** (`execute_sql`) — project ID: `qaeszeiaixsrmxnisexy`

---

## Step 1: Look Up Company in Supabase

Ask:
```
Which company is this project for? (type the name or part of it)
```

Search Supabase for a matching company:

```sql
SELECT id, name, freedcamp_project_id
FROM companies
WHERE lower(name) LIKE lower('%[input]%')
ORDER BY name;
```

If a match is found, save the `company_id`. If `freedcamp_project_id` is already set,
warn the user:
```
⚠️ This company already has a Freedcamp project ID: [freedcamp_project_id]
   Creating another project will overwrite it. Continue? (yes / no)
```

If no match is found, offer to proceed without linking (the project will still be
created in Freedcamp) or run `/add-company` first.

Save `company_id` if matched — used in Step 5 to store the project ID back.

---

## Step 3: Collect Company Code

Ask:
```
What is the 3-character company code?
(e.g. SCM for South Cobb Media, FNL for Funnelista)
```

Validate:
- Must be exactly 3 characters
- Letters only (A-Z), automatically uppercased
- If the user provides fewer or more than 3 characters, say:
  ```
  The company code must be exactly 3 characters. Please try again.
  ```
- Repeat until a valid 3-character code is provided

---

## Step 4: Collect Company Name

Ask:
```
What is the full company name?
(e.g. South Cobb Media)
```

- Accept as-is — do not alter capitalization or punctuation
- If left blank, ask again: "A company name is required. Please provide one."

---

## Step 5: Confirm Project Name

Construct the project name:
```
[CODE] - [Company Name]
```

Example: `SCM - South Cobb Media`

Present for confirmation:
```
The Freedcamp project will be created as:

  📁 [CODE] - [Company Name]
  Group: CPJ (Client Projects)

Confirm? (yes / no / edit)
```

- If **yes**: proceed to Step 6
- If **no**: restart from Step 3
- If **edit**: ask which part to change (code or name), collect the correction, re-confirm

---

## Step 6: Create Freedcamp Project

Use the Freedcamp MCP `freedcamp_create_project` tool:
- `project_name`: `[CODE] - [Company Name]`
- `group_id`: `1523677`

---

## Step 7: Save Project ID to Supabase

If a `company_id` was found in Step 1, store the returned Freedcamp project ID:

```sql
UPDATE companies
SET freedcamp_project_id = '[returned_project_id]'
WHERE id = '[company_id]';
```

If no company was matched, skip this step and note it in the summary.

---

## Step 8: Completion Summary

On success:
```
✅ Freedcamp Project Created

  Project:   [CODE] - [Company Name]
  Group:     CPJ (Client Projects)
  ID:        [returned project_id]
  Supabase:  [✅ Saved to companies table | ⚠️ No matching company found — run /add-company to link]

Next steps:
  • Run /add-project-task to add this company as a task in Freedcamp
  • Run /add-brand to create a brand under this company
  • Run /brand-kit to build the full brand kit
```

---

## Error Handling

| Situation | Action |
|---|---|
| No company found in Supabase | Offer to proceed without linking, or run /add-company first |
| Company already has a freedcamp_project_id | Warn user before overwriting |
| Code is not exactly 3 characters | Re-prompt, do not proceed |
| Company name is blank | Re-prompt, do not proceed |
| Freedcamp API returns an error | Show the error message and ask the user to try again |
| Duplicate project name | Freedcamp will return an error — inform the user and ask if they want to use a different code or name |
| Supabase UPDATE fails | Note the error, still show the Freedcamp project ID so user can store it manually |
