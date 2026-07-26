# This installer does not carry its own state seed

The state seed for this project lives at:

```
templates/state/state-file-organization.template.md
```

Phase 0 copies **that** file into the workspace as `_askos/state-file-organization.md`.
It is the only copy. There is deliberately not a second one in this folder.

## Why there is no seed here

askOS keeps all three state seeds together, `state.template.md`,
`state-daily-brief.template.md`, and `state-file-organization.template.md`, so that
one field name means one thing everywhere. That is why all three use `next_phase`
rather than one of them using `current_phase`.

A second copy of a seed inside a skill folder is how that guarantee breaks. Someone
adds a field to one copy, the installer reads the other, and a resumed install lands
on the wrong phase with no error to explain it. The rule is the same one
`lib/archive-rule.md` states for shared logic: if a skill contains a restatement,
delete the restatement and link to the canonical file instead.

## What the seed contains

For reference, so nobody has to open it to know what to expect:

- `project`, `plugin_version`, `started`, `last_session`, `active_company`
- `file_organization_complete`, which flips true only at the end of Phase 4
- `next_phase`, the phase the installer resumes at
- `stages`, keys `"0"` through `"4"`, each with a `name` and a `status` of `pending`, `in_progress`, `complete`, or `skipped`
- `safe_zones_path`, set in Phase 1
- `calibration`, with `weeks_completed`, `target_weeks`, and `next_check_due`, set in Phase 4

The phase names in `stages` match the five phase scripts in this skill's `phases/`
folder. If they ever diverge, the seed is canonical and the phase filenames get
renamed to match, not the other way round.
