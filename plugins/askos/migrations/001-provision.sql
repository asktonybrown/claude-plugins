-- 001-provision.sql
--
-- Adds the columns the /provision skill and lib/output-contract.md depend on.
-- Project: qaeszeiaixsrmxnisexy
--
-- Safe to run more than once. Every statement is guarded with "if not exists",
-- and the whole file runs inside one transaction, so a failure anywhere leaves
-- the database exactly as it was rather than half migrated.
--
-- Run it before the first /provision. Step 4 of the skill uses
-- "on conflict (entity) where entity is not null", which needs the partial
-- unique index created at the bottom of this file. Without it, the insert
-- fails with "no unique or exclusion constraint matching the ON CONFLICT
-- specification".

begin;

-- ---------------------------------------------------------------------------
-- companies
-- ---------------------------------------------------------------------------

-- The shared drive a company's folder lives on, distinct from the folder id.
-- Every Google Drive call against a shared drive needs supportsAllDrives=true
-- plus the drive id for searches. Without this column, skills cannot tell a
-- shared-drive folder from a My Drive folder, and the My Drive case silently
-- loses every client file when the owning account is closed. Null means the
-- folder is in My Drive, which is allowed but flagged.
alter table companies add column if not exists drive_id text;

-- When the company first had all five identifiers set or explicitly declined.
-- Written once by step 9 and never overwritten, so it records completion rather
-- than the last time somebody ran a check. The daily watchdog reads null here
-- as "this client was never finished" and surfaces it.
alter table companies add column if not exists provisioned_at timestamptz;

-- Decisions that are not identifiers. Chiefly the record of what a client
-- declined: no Freedcamp project, no GHL location, no Drive folder. Without it,
-- repair mode cannot tell "never asked" apart from "asked and refused", so it
-- asks the same three questions on every single run until somebody caves.
-- Defaulted to an empty object and not null so the || merge operator used
-- throughout the skill never has to handle a null left-hand side.
alter table companies
  add column if not exists provisioning_state jsonb not null default '{}'::jsonb;

comment on column companies.drive_id is
  'Shared drive id. Null means the folder is in My Drive.';
comment on column companies.provisioned_at is
  'Set once, when all five provisioning identifiers are set or declined.';
comment on column companies.provisioning_state is
  'Provisioning decisions, including recorded declines. See skills/provision/steps/.';

-- ---------------------------------------------------------------------------
-- brands
-- ---------------------------------------------------------------------------

-- Same reason as companies.drive_id. A brand folder is created under the
-- company folder, so it inherits the company's shared drive, but the id is
-- stored on the brand row too: the destination cascade in
-- lib/output-contract.md resolves brands.drive_folder_id before it ever looks
-- at the company, and it needs the drive id alongside to pass
-- supportsAllDrives correctly without a second lookup.
alter table brands add column if not exists drive_id text;

comment on column brands.drive_id is
  'Shared drive id for the brand folder. Normally inherited from the company.';

-- ---------------------------------------------------------------------------
-- intake_deliverables, for the output contract
-- ---------------------------------------------------------------------------

-- Which folder the file was actually written to. drive_file_id already records
-- the file; this records the destination, so an orphaned or misfiled
-- deliverable can be traced to the folder that was resolved for it.
alter table intake_deliverables add column if not exists drive_folder_id text;

-- Which level of the six-step destination cascade matched, for example
-- 'task_context', 'intake_stages', 'brands', 'companies', or 'orphan'. Tells
-- you whether a file landed in the right place by design or by fallback.
alter table intake_deliverables add column if not exists resolved_from text;

-- The Multica workdir the agent ran in. That directory is scratch and is gone
-- by the time anyone looks, so the path is the only remaining link between a
-- deliverable row and the run that produced it.
alter table intake_deliverables add column if not exists work_dir text;

-- The machine the daemon ran on. The daemon has run as three different users
-- across two machines; without this, 27 writes across three hosts cannot be
-- attributed to the host that made them.
alter table intake_deliverables add column if not exists daemon_host text;

-- Why the destination cascade returned nothing, in plain words, for example
-- 'no drive_folder_id on company ASK'. An orphan is nearly always an
-- incompletely provisioned company, and this column names which one.
alter table intake_deliverables add column if not exists orphan_reason text;

comment on column intake_deliverables.resolved_from is
  'Which level of the destination cascade matched. See lib/output-contract.md.';
comment on column intake_deliverables.orphan_reason is
  'Why no destination folder resolved. Set only when status = ''orphaned''.';

-- Orphans are a small fraction of rows and are read on their own by the daily
-- watchdog. A partial index keeps that scan cheap and keeps the index tiny,
-- rather than indexing every completed deliverable to find the few broken ones.
create index if not exists intake_deliverables_orphaned_idx
  on intake_deliverables (status)
  where status = 'orphaned';

-- ---------------------------------------------------------------------------
-- The entity uniqueness guarantee
-- ---------------------------------------------------------------------------

-- Fail early and readably if two companies already share an entity code.
-- Without this guard the create index below fails with a generic unique
-- violation that names one arbitrary value and nothing else.
do $$
declare
  dupes text;
begin
  select string_agg(entity || ' (' || n || ' rows)', ', ' order by entity)
    into dupes
  from (
    select entity, count(*) as n
    from companies
    where entity is not null
    group by entity
    having count(*) > 1
  ) d;

  if dupes is not null then
    raise exception
      'Cannot add unique index on companies(entity): duplicate codes already exist: %. Merge or re-code these companies first.',
      dupes;
  end if;
end
$$;

-- The entity code is the join key to the product taxonomy, the folder tree, and
-- ticket prefixes. Two companies sharing a code means tickets and deliverables
-- route to the wrong client, quietly. The index is partial so the 21 existing
-- rows with a null entity stay legal and can be backfilled one at a time by
-- /provision in repair mode; in Postgres, null values would not collide anyway,
-- but the predicate makes the intent explicit and keeps the index small.
-- It is also the conflict target for the upsert in step 4 of the skill.
create unique index if not exists companies_entity_uniq
  on companies (entity)
  where entity is not null;

commit;

-- ---------------------------------------------------------------------------
-- Rollback
-- ---------------------------------------------------------------------------
--
-- Dropping these columns destroys data: recorded declines, provisioning
-- timestamps, and the provenance of every deliverable written since the
-- migration ran. Read that sentence again before uncommenting anything.
-- Dropping the index alone is safe and reversible.
--
-- begin;
--
-- drop index if exists companies_entity_uniq;
-- drop index if exists intake_deliverables_orphaned_idx;
--
-- alter table intake_deliverables drop column if exists orphan_reason;
-- alter table intake_deliverables drop column if exists daemon_host;
-- alter table intake_deliverables drop column if exists work_dir;
-- alter table intake_deliverables drop column if exists resolved_from;
-- alter table intake_deliverables drop column if exists drive_folder_id;
--
-- alter table brands drop column if exists drive_id;
--
-- alter table companies drop column if exists provisioning_state;
-- alter table companies drop column if exists provisioned_at;
-- alter table companies drop column if exists drive_id;
--
-- commit;
