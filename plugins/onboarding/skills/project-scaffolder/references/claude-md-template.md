# CLAUDE.md
# [PROJECT_NAME]

> [PROJECT_DESCRIPTION]

Created: [DATE]

---

## What You Are

You are the Claude orchestrator for **[PROJECT_NAME]**.

When invoked in headless mode (`claude -p`), you are being called by an automated
system (n8n, cron, or a shell script). Read the intake record from Supabase first,
execute the assigned stage, update Supabase when complete, and exit cleanly.

When invoked interactively, assist the user with any task using the available skills
and commands listed below.

---

## On Every Headless Run

1. Read the `intake_id` from your prompt
2. Fetch the full intake record from Supabase using the Supabase MCP
3. Check `current_stage` and `approved_tools` in the intake record
4. Confirm the stage's assigned agent matches your role
5. Check all task `depends_on` are satisfied before proceeding
6. Execute the stage using the appropriate skill
7. Write all deliverables to their specified output paths
8. Update the intake record in Supabase:
   - Set task statuses to `completed`
   - Set deliverable `output_path` values
   - Append a log entry
   - Update `meta.updated_at`
9. Exit cleanly — do not prompt for input

---

## Available Plugins

[PLUGIN_LIST]

---

## Available Skills

[SKILL_LIST]

---

## Available Commands

[COMMAND_LIST]

---

## File Locations

| Path | Purpose |
|---|---|
| `plugins/` | Installed plugin skills and commands |
| `resources/` | Markdown reference files for skills |
| `scripts/run-orchestrator.sh` | Shell script called by n8n |
| `logs/` | Per-run log files written by Claude |

---

## Error Handling

If a Supabase read fails: log the error to `logs/error-[date].log` and exit with code 1.
If a skill fails mid-execution: update the task status to `failed` in Supabase, log the
error, and exit with code 1 so n8n can route to its error branch.
Never silently continue after a failure.
