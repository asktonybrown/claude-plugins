# /new-plugin-project

Invoke the `onboarding:project-scaffolder` skill.

Scaffolds a new Claude Code project folder with:
- A default `CLAUDE.md` tailored to the selected plugins
- A `.claude/settings.json` with approved tools and MCP permissions
- Standard directory structure (`plugins/`, `resources/`, `scripts/`, `logs/`)
- Selected plugins copied in from the installed plugin registry
- A ready-to-use `run-orchestrator.sh` script

Presents all currently installed plugins and asks which to include before creating anything.
