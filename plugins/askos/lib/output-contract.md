# The output contract

**Every skill that can run headless ends with this sequence. No exceptions, no restating it locally.**

## Why this exists

A Multica agent writes into `<daemon user home>/multica_workspaces/<workspace>/<task>/workdir`, a fresh directory per task. Nothing reads it again, and the server receives only the agent's text, never its files. Verified across 32 live tasks: 27 `Write` calls, 21 deliverables that survived.

**A file persists only because a skill explicitly sent it somewhere. The workdir is scratch.**

## Destination: Google Drive, always

Not the local entity tree. A headless task has no reliable path to anyone's local disk, and the daemon has run as three different users on two machines. Drive is the only destination both execution contexts reach.

| Context | Writes to |
|---|---|
| Headless, autopilot or issue task | Drive, always. Plus a deliverable row and an issue comment. |
| Interactive, Cowork | The local entity tree **and** Drive. |

## Resolving the destination folder

First hit wins.

1. Explicit `drive_folder_id` in the task context
2. `intake_stages.drive_folder_id`, if inside an intake stage
3. `intakes.drive_folder_id`
4. `brands.drive_folder_id`, if `brand_id` is known
5. `companies.drive_folder_id`, resolved per `lib/supabase.md`
6. Nothing: **the orphan path**

Carry `companies.drive_id` alongside and pass `supportsAllDrives: true` on every Drive call. A shared-drive destination without it fails in a way that reads as a permissions error and wastes an hour.

## The five steps

1. **RESOLVE** the folder via the cascade. Record which level matched.
2. **NAME** the file: `YYYY-MM-DD-<slug>.<ext>`, in the subfolder your skill owns.
3. **UPLOAD** to that folder. Prose becomes a Google Doc; JSON, CSV, and code stay as files.
4. **RECORD** an `intake_deliverables` row:

```sql
insert into intake_deliverables
 (intake_id, stage_id, name, filename, output_path,
  drive_folder_id, drive_file_id, drive_url, resolved_from,
  work_dir, daemon_host, status, approved, agent)
values ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10,$11,'completed',false,$12);
```

5. **REPORT** the `drive_url` as a comment on the issue, so the link is on the board without opening Drive.

**`approved = false` is load-bearing.** It is how the review rule survives an autopilot that has no approval gate. The file exists and is linked; nothing treats it as publishable until a human flips it.

## Subfolder ownership

| Skill | Subfolder |
|---|---|
| `morning-brief` | `Briefs/` |
| `audit`, `tune-up` | `Audits/` |
| `scaffold` audit mode | `Ops/drift/` |
| `tidy-downloads` | `Ops/tidy-plans/` |
| `voice-writer` | `Drafts/` |
| `wf-*` | `_org/<dept>/` |

## The orphan path

If the cascade returns nothing, do **not** proceed as if you succeeded and do **not** leave the file in the workdir.

1. Attach the file to the Multica issue. Server-side storage survives the workdir.
2. Write the deliverable row with `status = 'orphaned'` and `orphan_reason`.
3. Comment naming exactly what failed to resolve, for example "no `drive_folder_id` on company ASK".

An orphan is a configuration bug, nearly always a company that was never fully provisioned. The daily watchdog reads orphaned rows alongside failed autopilot runs so it surfaces within a day.

## Provenance

Always populate `work_dir` and `daemon_host`. Without them a file cannot be traced back to the machine that made it, which is the situation the July 2026 runs left behind: 27 writes across three hosts and no way to tell which produced what.
