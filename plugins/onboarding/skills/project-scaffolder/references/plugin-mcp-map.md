# Plugin → MCP Permission Map

When generating `settings.json`, read this file to determine which MCP tool
permissions to add to the `allow` list for each selected plugin.

Update this file whenever a new plugin is added to the marketplace.

---

## Base Tools (always included regardless of plugins)

```
Read
Write
Edit
Bash
```

---

## Plugin MCP Requirements

### growth-engine
No MCP permissions required by default. Growth Engine skills use built-in
tools (Read, Write, WebSearch, WebFetch) only.

```json
[]
```

---

### onboarding
Requires Supabase, Google Drive, and Freedcamp.

```json
[
  "mcp__72d56bc4__execute_sql",
  "mcp__72d56bc4__apply_migration",
  "mcp__60f144cc__create_file",
  "mcp__60f144cc__read_file_content",
  "mcp__60f144cc__download_file_content",
  "mcp__60f144cc__search_files",
  "mcp__60f144cc__get_file_metadata",
  "mcp__832b0cf9__freedcamp_create_project",
  "mcp__832b0cf9__freedcamp_create_task",
  "mcp__832b0cf9__freedcamp_update_task",
  "mcp__832b0cf9__freedcamp_get_project",
  "mcp__832b0cf9__freedcamp_list_projects"
]
```

---

### core-conversion-miracle
Requires Google Drive for writing deliverable documents.

```json
[
  "mcp__60f144cc__create_file",
  "mcp__60f144cc__read_file_content"
]
```

---

## Adding a New Plugin

When a new plugin is added to the marketplace, add an entry here:

```markdown
### plugin-name
One sentence describing why these MCPs are needed.

```json
[
  "mcp__<connector-id>__<tool-name>"
]
```
```

The connector IDs currently in use:
- `mcp__72d56bc4` — Supabase
- `mcp__60f144cc` — Google Drive
- `mcp__832b0cf9` — Freedcamp
- `mcp__f1a9d67f` — Airtable
