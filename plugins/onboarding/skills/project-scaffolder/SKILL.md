---
name: project-scaffolder
description: >
  Scaffolds a new Claude Code project folder with CLAUDE.md, settings.json, standard
  directory structure, and selected plugins copied from the installed plugin registry.
  Use whenever the user wants to create a new Claude project, set up a new workspace,
  run /new-plugin-project, or says "scaffold a project", "set up a new project folder",
  "create a Claude workspace", or "start a new project". Always present the installed
  plugin list and let the user choose which to include before creating anything.
---

# Project Scaffolder

Scaffolds a complete, ready-to-use Claude Code project folder with CLAUDE.md,
settings.json, directory structure, and selected plugins installed from the registry.

## Tools Required

- **Bash** — create directories, copy files, write scripts
- **Read** — read installed plugin metadata and reference templates
- **Write** — create CLAUDE.md, settings.json, run-orchestrator.sh

## Step 1: Collect Project Details

Ask all questions in one block:

```
New project setup — please provide:

1. Project name: (e.g. "acme-growth", "southcobb-media") — lowercase, hyphens only
2. Project location: (full path where the folder should be created,
   e.g. /Users/tony/projects — press Enter to use ~/projects)
3. Project description: (one sentence — what is this project for?)
4. Orchestrator model: (press Enter to use claude-sonnet-4-6)
5. Max turns per run: (press Enter to use 20)
```

Defaults:
- Location: `~/projects`
- Model: `claude-sonnet-4-6`
- Max turns: `20`

Validate project name: lowercase letters, numbers, hyphens only. Re-prompt if invalid.

---

## Step 2: Discover Installed Plugins

Resolve the home directory dynamically:

```bash
HOME_DIR=$(eval echo ~)
PLUGIN_REGISTRY="$HOME_DIR/.claude/plugins/installed_plugins.json"
PLUGIN_CACHE="$HOME_DIR/.claude/plugins/cache"
PLUGIN_REPO=$(find "$HOME_DIR" -maxdepth 6 -name "marketplace.json" -path "*claude-plugins*" 2>/dev/null | head -1 | xargs dirname 2>/dev/null)
```

Read the installed plugin registry from `$PLUGIN_REGISTRY`.

Scan the plugin cache for available plugin metadata:

```bash
find "$PLUGIN_CACHE" -name "plugin.json" | sort
```

Read each `plugin.json` found and collect:
- Plugin name
- Version
- Description
- Install path

If `$PLUGIN_REPO` was found, also scan it for plugins not yet installed:

```bash
find "$PLUGIN_REPO/plugins" -name "plugin.json" | sort
```

Build a combined list — installed plugins first, then local-only plugins labeled
`(local, not installed)`.

If neither registry nor cache is found, tell the user:
```
⚠️ Could not locate the Claude plugin registry at $HOME/.claude/plugins/.
Please confirm your Claude installation path and try again.
```

---

## Step 3: Present Plugin Selection

Present the full list clearly:

```
Available plugins — select which to include in this project:

INSTALLED
  [1] growth-engine@asktonybrown (v1.0.0)
      A 6-stage business growth system — research, offer, message, monetize, content, traffic
  [2] onboarding@asktonybrown (v1.0.0)
      Client onboarding — company, brand, brand kit, project scaffolding

LOCAL (not yet installed)
  [3] core-conversion-miracle (v1.0.0)
      Master conversion asset builder — VSL, webinar, sales letter

Type the numbers of the plugins to include, separated by commas.
Or press Enter to include all installed plugins.
```

Save the selected plugin list as `selected_plugins[]`.

---

## Step 4: Confirm Before Creating

Show a summary and ask for confirmation:

```
Project to be created:

  Name:        [project-name]
  Location:    [full/path/project-name]
  Description: [description]
  Model:       [model]
  Max turns:   [max_turns]

  Plugins:
    • [plugin 1 name]
    • [plugin 2 name]

  Structure:
    [project-name]/
      CLAUDE.md
      .claude/
        settings.json
      plugins/
        [plugin-1]/
        [plugin-2]/
      resources/
      scripts/
        run-orchestrator.sh
      logs/

Create this project? (yes / no)
```

---

## Step 5: Dry Run — Show Exact Commands

Before creating anything, resolve all paths and display the exact commands
that will be executed. This gives the user a final chance to catch mistakes.

```
Here are the exact commands that will run:

DIRECTORIES
  mkdir -p /resolved/path/[project-name]
  mkdir -p /resolved/path/[project-name]/.claude
  mkdir -p /resolved/path/[project-name]/plugins
  mkdir -p /resolved/path/[project-name]/resources
  mkdir -p /resolved/path/[project-name]/scripts
  mkdir -p /resolved/path/[project-name]/logs

PLUGINS
  cp -r /resolved/cache/[plugin-1] /resolved/path/[project-name]/plugins/[plugin-1]
  cp -r /resolved/cache/[plugin-2] /resolved/path/[project-name]/plugins/[plugin-2]

FILES TO GENERATE
  CLAUDE.md              → /resolved/path/[project-name]/CLAUDE.md
  settings.json          → /resolved/path/[project-name]/.claude/settings.json
  run-orchestrator.sh    → /resolved/path/[project-name]/scripts/run-orchestrator.sh

Run these commands? (yes / no / edit)
```

- **yes** → proceed to Step 6
- **no** → abort, nothing has been created
- **edit** → return to Step 1 to change any inputs

Do not execute any filesystem commands until the user confirms here.

---

## Step 6: Create Directory Structure

```bash
PROJECT_PATH="[resolved_location]/[project-name]"

mkdir -p "$PROJECT_PATH"
mkdir -p "$PROJECT_PATH/.claude"
mkdir -p "$PROJECT_PATH/plugins"
mkdir -p "$PROJECT_PATH/resources"
mkdir -p "$PROJECT_PATH/scripts"
mkdir -p "$PROJECT_PATH/logs"
```

---

## Step 7: Copy Selected Plugins

For each selected plugin, copy from the install cache into the project's plugins/ folder:

```bash
cp -r "[install_path]" "$PROJECT_PATH/plugins/[plugin-name]"
```

For local-only plugins (not yet installed), copy from the local repo:

```bash
cp -r "/Users/asktony/Documents/Claude/Projects/claude-plugins/plugins/[plugin-name]" \
  "$PROJECT_PATH/plugins/[plugin-name]"
```

After copying, confirm each plugin was copied successfully before proceeding.

---

## Step 8: Generate CLAUDE.md

Read the template from `references/claude-md-template.md`.

Fill in:
- `[PROJECT_NAME]` → the project name
- `[PROJECT_DESCRIPTION]` → the description
- `[PLUGIN_LIST]` → bulleted list of selected plugins with their descriptions
- `[SKILL_LIST]` → flattened list of all skills from selected plugins
  (read each plugin's skills/ directory to build this list)
- `[COMMAND_LIST]` → flattened list of all commands from selected plugins
- `[DATE]` → today's date

Write to `$PROJECT_PATH/CLAUDE.md`.

---

## Step 9: Generate settings.json

Read the template from `references/settings-template.json`.
Read the MCP permission map from `references/plugin-mcp-map.md`.

Fill in:
- `[MODEL]` → selected model
- `[MAX_TURNS]` → selected max turns
- MCP permissions → for each selected plugin, look up its entry in
  `references/plugin-mcp-map.md` and merge all required MCP tool names
  into the `allow` list. Deduplicate — if two plugins share an MCP tool,
  only include it once.

Always include base tools from the map's "Base Tools" section:
`Read`, `Write`, `Edit`, `Bash`

Write to `$PROJECT_PATH/.claude/settings.json`.

---

## Step 10: Generate run-orchestrator.sh

Read the template from `references/run-orchestrator-template.sh`.

Fill in:
- `[PROJECT_PATH]` → the full project path
- `[MODEL]` → selected model
- `[MAX_TURNS]` → selected max turns

Write to `$PROJECT_PATH/scripts/run-orchestrator.sh`.

Make it executable:
```bash
chmod +x "$PROJECT_PATH/scripts/run-orchestrator.sh"
```

---

## Step 11: Completion Summary

```
✅ Project Created — [project-name]

  Location:    [full path]
  Plugins:     [plugin names]

  Files created:
    CLAUDE.md
    .claude/settings.json
    scripts/run-orchestrator.sh
    plugins/[each plugin]/
    resources/   (empty — add your markdown reference files here)
    logs/        (empty — Claude will write run logs here)

  To run the orchestrator:
    cd [project-path]
    claude -p "your prompt" --cwd [project-path]

  Or via script (pass intake_id as argument):
    SUPABASE_ANON_KEY=xxx SUPABASE_URL=https://xxx.supabase.co \
    ./scripts/run-orchestrator.sh [intake-id]

Next steps:
  • Edit CLAUDE.md to add project-specific instructions
  • Edit .claude/settings.json to adjust MCP permissions
  • Run /add-company to create your first client record
```
