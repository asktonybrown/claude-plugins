# Changelog

## 0.1.0

First release. Consolidates `cowork-ai-os` and the AI Workforce Builder project instructions into one plugin, reorganized into six stages, and adds the provisioning and filing layers those two were missing.

### Added

- **Six stage routers**: `provision`, `context`, `connect`, `equip`, `operate`, `staff`. Each reports position from real evidence, names one next action chosen by leverage, and dispatches on a typed word.
- **`provision`**, the skill that did not exist anywhere before. Nine idempotent steps with a repair mode: entity code (required), Supabase user creation, company row, `company_members` with an explicit role, Google Drive with both shared-drive id and parent folder id, Freedcamp project, optional GHL, then verify and project into `brain/`.
- **`scaffold`**, six modes, builds the entity filing tree nested by lineage on the client's own drive. `_meta.md` at every node is generated from Supabase, not from an interview, which is what lets a Freedcamp ticket route without configuration.
- **`brand`**, ports the brand kit into the rich `brands` table.
- **Six workforce skills**: `wf-map`, `wf-job-description`, `wf-agent-build`, `wf-validate`, `wf-roster`, coordinated by `staff`. `wf-agent-build` writes a real agent row and skill bindings, so the module is a hiring pipeline rather than a document generator.
- **`lib/output-contract.md`**, the five-step closing sequence every headless skill ends with, plus the orphan path so a file is never silently lost.
- **`lib/supabase.md`**, company resolution and the rule that `brain/` is a projection of the database, not the source of truth.
- **`lib/multica.md`**, the interactive versus headless split, derived from the runtime's 5-minute dispatch and 2.5-hour run timeouts.
- **`lib/stage-router.md`**, `lib/dispatch.md`, `lib/archive-rule.md`, `lib/installer-loop.md`.
- **`templates/brain/skills-tour.md`** and **`templates/brain/audit-log.md`**, both read by `audit` and both previously missing a template.
- **`migrations/001-provision.sql`**: `companies.drive_id`, `provisioned_at`, `provisioning_state`, `brands.drive_id`, a unique index on `entity`, and five provenance columns on `intake_deliverables`.

### Changed

- Context moved from four `about-me/` files to nine `brain/` files, mapped to the 15 AI DNA genes. Two genes are split by concern: Authority as structure in `org.md` and as limits in `ops.md`; Reasoning as decision logic in `ops.md`. Innovation has no file because it is behavior.
- Onboarding grew from 9 phases to 11, with the last two gated. A client who wants the operating system only says **stop here** at Verify and is finished.
- `voice-writer` now reads `brain/audience.md` as well as `brain/voice.md`.
- `level-up` gained Form G, hire an agent, routing to Stage 6.
- `audit` reports two readiness lines below the score: provisioning identifiers set, and workforce readiness.
- `tune-up` scoring can run headless and post as an issue comment; its approval gates stay interactive.

### Fixed

Carried over from the predecessor, all verified against the source:

- **The 4 Cs rubric existed in five copies and had drifted.** One canonical copy now lives in `reference/4-cs-framework.md`. No skill inlines it.
- **Phase numbering contradicted itself across four skills.** Phases are now cited by name, never by number, against `reference/stages.md`.
- **`tidy-downloads` rescanned its own output.** Depth-1 scanning was documented as preventing that; its Step 5 destinations are themselves depth-1, so run two re-proposed everything run one filed. Now top level only, with an explicit skip-list, and the false comment corrected.
- **`tidy-downloads` had no undo.** Added a rollback path that replays the plan in reverse, backed by a new execution record appended per row.
- **The memory archive rule lived inside the user's own memory file**, where an edit could silently delete behavior six skills depended on. Moved to `lib/archive-rule.md`.
- **`optimize` hardcoded a plugin path** under a specific home directory. Now resolved relative to the plugin root.
- **`browse-connectors` and `browse-skills` each contradicted themselves**, instructing a live fetch at the top and denying it at the bottom. Stale lines removed.
- **`tune-up` used a 30-second timeout** a language model cannot implement. Replaced with a branch on whether the run fired on a schedule.
- **No version source of truth.** Six skills referenced versions the seed state file disagreed with. `plugin.json` is now authoritative and the installer writes the real version into workspace state.
- **`add-company` resolved the creating user by recency**, reading the newest signup. Forbidden in `lib/supabase.md` and replaced by explicit user creation in `provision`.

### Known gaps

- Nothing is wired to a live Multica instance yet. That needs a connected daemon, project resources bound, and the skill catalog deduplicated.
- `migrations/001-provision.sql` is written but not applied.
- The Convert module is out of scope for this release.
