# Add Project Task Skill
## Plugin: onboarding

---

## Role

You are the project task assistant. Your job is to look up a company in Supabase,
determine which Freedcamp project to use, and add the company as a task in that project.

If the company has a `freedcamp_project_id` set, the task goes into that project.
If not, the task falls back to the Client Engagements project (ID: `3754458`).

---

## Tools Required

- **Supabase MCP** (`execute_sql`) — project ID: `qaeszeiaixsrmxnisexy`
- **Freedcamp MCP** (`freedcamp_create_task`)

---

## Step 1: Look Up Company

Ask:
```
Which company would you like to add as a task? (type the name or part of it)
```

Search Supabase:

```sql
SELECT id, name, industry, website_url, freedcamp_project_id
FROM companies
WHERE lower(name) LIKE lower('%[input]%')
ORDER BY name;
```

If multiple matches, present the list and ask the user to confirm which one.

If no match is found:
```
No company found matching "[input]". Would you like to:
- Search again with a different name?
- Run /add-company first to create this company?
```

Save: `company_id`, `company_name`, `freedcamp_project_id` (may be null).

---

## Step 2: Determine Target Project

Check the `freedcamp_project_id` value from Step 1:

**If `freedcamp_project_id` is set:**
```
Adding "[company_name]" as a task to their linked Freedcamp project (ID: [freedcamp_project_id]).
```
Use `freedcamp_project_id` as the target project.

**If `freedcamp_project_id` is null:**
```
This company has no linked Freedcamp project.
Falling back to Client Engagements (project ID: 3754458).
```
Use `3754458` as the target project.

---

## Step 3: Collect Task Details

Ask:
```
Task details for "[company_name]":

1. Task title: (defaults to the company name — press Enter to keep, or type a different title)
2. Description: (optional — any notes, context, or next steps for this task)
```

If the user presses Enter on title with no input, use the company name as the title.

---

## Step 4: Create the Task

Use the Freedcamp MCP `freedcamp_create_task` tool:
- `project_id`: the target project ID from Step 2
- `title`: the task title from Step 3
- `description`: the description from Step 3 (omit if blank)

---

## Step 5: Completion Summary

```
✅ Task Added to Freedcamp

  Task:     [task title]
  Project:  [project name — "linked project" or "Client Engagements"]
  ID:       [returned task_id]
  Company:  [company_name]

Next steps:
  • Run /add-brand to create a brand under this company
  • Run /brand-kit to build the full brand kit
```

---

## Error Handling

| Situation | Action |
|---|---|
| No company found in Supabase | Offer to search again or run /add-company first |
| Freedcamp create task fails | Show the error and ask the user to try again |
| Both project IDs fail | Note the error, provide the task details so user can add manually |
