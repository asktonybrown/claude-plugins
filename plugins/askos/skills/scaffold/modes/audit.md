# Mode: audit

**Finds drift** between the tree on disk, `brain/business.md`, and the `companies` and `brands` tables. Reports it. Fixes nothing.

**This is the only mode that can run headless.** See `lib/multica.md`. It asks no questions, gates on nothing, and writes one file, which is exactly the shape a scheduled task needs.

Read `SKILL.md` first, including the tree diagram and the four design decisions. Read `lib/output-contract.md` before writing the report, because this mode ends with the five steps in that file and does not restate them.

---

## The rule

> "I report. I do not fix. Every finding names the mode that fixes it, and the client or a later interactive run does the fixing."

An audit that quietly repairs what it finds is an audit nobody can trust, because the next run always comes back clean. It also turns the one headless mode into a mode that writes structure while nobody is watching, which is the thing `lib/multica.md` exists to prevent.

---

## Step 1: Preconditions

Read `scaffold_root` from `_askos/state.md`. If it is null, that is itself the finding. Do not stop silently:

- **Interactive:** say the tree has not been built and point at **init**.
- **Headless:** write a one-finding report saying `scaffold_root` is null, upload it per `lib/output-contract.md`, and stop. A scheduled audit that produces nothing is indistinguishable from a scheduled audit that did not fire.

Resolve the company per `lib/supabase.md`. Headless, the company comes from the task context; never resolve by recency.

## Step 2: Read all three sources

**The tree.** `device_list_dir` recursive from the root. Every folder, every `_meta.md`.

**The database.** Per `lib/supabase.md`:

```sql
select id, name, entity, drive_folder_id, freedcamp_project_id, provisioned_at
from companies where id = $1;

select id, brand_name, entity, drive_folder_id, status
from brands where company_id = $1 order by brand_name;
```

**The projection.** `brain/business.md`, the Brands table and the Offers by product class table.

Where the projection and the database disagree, the database is right and the disagreement is a finding of its own. Flow is one direction, per `lib/supabase.md`.

## Step 3: The eight drift checks

Run all eight, every time. A check that finds nothing still appears in the report as a clean line, because "zero orphan folders" is information and a missing section reads as a check that was skipped.

**1. Orphan folders.** A node in the tree that nothing in `brain/business.md` or the database knows about. Usually somebody created a folder by hand. Fix: add it to `brain/business.md`, or accept it and let the next audit keep flagging it.

**2. Missing folders.** The reverse. A brand row, or a product or offer in `brain/business.md`, with no node in the tree. Fix: **entity** for a whole branch, **offer** or **campaign** for a single node.

**3. Products with no offer.** A product node whose `offers/` container is empty. Not always wrong, but a product nobody can buy is a common and expensive oversight. Fix: **offer**, or mark the product's status.

**4. Offers with no campaign.** An offer node whose `campaigns/` container is empty. Means a priced thing that nothing is driving traffic at. Fix: **campaign**.

**5. `_meta.md` missing.** A node folder with no `_meta.md` at all. That node is browsable and not queryable, which defeats design decision 4. Fix: **entity** re-run, which writes the missing file and skips the ones that are there.

**6. `_meta.md` missing required fields.** Read each `_meta.md` and check the fields marked required in the matching template in `templates/`. A surviving `~~placeholder` in a required field counts as missing. Report the field name, not just the file.

**7. `_meta.md` disagrees with the database.** A generated field whose value no longer matches the row it came from: a renamed brand, a changed `freedcamp_project_id`, an entity code that was corrected in Supabase. These are the quiet ones. A stale `freedcamp_project_id` routes tickets into the wrong project and looks like nothing at all. Fix: **entity** re-run after the client confirms, since this mode never overwrites a `_meta.md`.

**8. Shape violations.** A path that does not match the one shape: a product sitting directly under an entity with no brand level, a missing plural container, a slug with spaces or uppercase, or a campaign path deep enough to be at risk of truncation. Report the path and what is wrong with it. Fix: **map**, which is the only mode that can move anything, and only from an approved plan.

## Step 4: Rank the findings

Not alphabetically and not by count. By what a wrong answer costs:

1. Stale or missing `freedcamp_project_id` on a product. Work routes to the wrong board or nowhere.
2. `_meta.md` disagreeing with the database. Silent, and every downstream skill reads it.
3. Shape violations. Other skills resolve paths against the one shape and will simply not find things.
4. Missing folders for rows that exist. Deliverables take the orphan path in `lib/output-contract.md`.
5. Missing required fields.
6. Products with no offer, offers with no campaign.
7. Orphan folders. Untidy, rarely harmful.

## Step 5: Write the report

```markdown
# Tree drift: <company name> (<entity>)

Generated by `/scaffold` audit mode at <ISO timestamp>. Read only: nothing was changed.

**Tree:** <root>
**Scanned:** <N> entities, <B> brands, <P> products, <O> offers, <C> campaigns, <M> `_meta.md` files.
**Findings:** <total>, of which <high> need attention this week.

## What needs attention first

| # | Finding | Where | Cost of leaving it | Fix |
|---|---|---|---|---|
| 1 | `freedcamp_project_id` is 3748425, database says 3748428 | ASK/.../products/managed-agents/_meta.md | Tickets route to the Service board instead of Consulting | re-run **entity** |
| 2 | No `_meta.md` | HOM/brands/hometownguide/products/voiceai | Nothing can query this node | re-run **entity** |

## All eight checks

| Check | Result |
|---|---|
| 1. Orphan folders | 3 found |
| 2. Missing folders | 1 found |
| 3. Products with no offer | 11 found |
| 4. Offers with no campaign | 4 found |
| 5. `_meta.md` missing | 2 found |
| 6. Required fields missing | 7 found |
| 7. `_meta.md` disagrees with database | 1 found |
| 8. Shape violations | none |

## Detail

One section per check that found something. Full paths, one row per finding, the specific field named.
```

Name the field and the path in every row. "Some `_meta.md` files are incomplete" is not a finding anyone can act on.

## Step 6: Deliver

Follow `lib/output-contract.md` end to end. Do not restate it here and do not improvise a destination.

The subfolder this mode owns is **`Ops/drift/`**. The filename is `YYYY-MM-DD-drift-<entity>.md`.

Resolve the folder with the cascade in that file, carry `companies.drive_id`, pass `supportsAllDrives: true`, record the `intake_deliverables` row with `approved = false`, and comment the `drive_url` on the issue. If the cascade returns nothing, take the orphan path; do not leave the report in the workdir.

**The report goes to Drive, not into the tree.** A headless run has no reliable path to anyone's local disk, and a drift report filed inside the thing it is auditing is a file that the next audit reports as an orphan.

Interactive, write it to Drive as well and give the client the link. Do not read the whole report into the conversation; give the count, the top three findings, and the link.

## Step 7: Log

Append one line to `brain/memory.md`: mode, entity, total findings, high-priority count, and the `drive_url`. Then run the archive check per `lib/archive-rule.md`.

Headless, still log. The trail is what the daily watchdog reads.

---

## Headless behavior, stated plainly

| | Interactive | Headless |
|---|---|---|
| Asks questions | Never in this mode | Never |
| Gates on a typed word | No | No |
| Writes the report | Drive | Drive |
| Fixes anything | No | No |
| Offers a next action | Yes, names the mode | Names the mode in the report, offers nothing |
| Company resolution | Per `lib/supabase.md` | From the task context only |

If a scheduled task asks for any other scaffold mode, run `audit` instead and put one line at the top of the report saying which mode was requested and that it needs a person.

---

## Failure modes

| What happens | What you do |
|---|---|
| `scaffold_root` null | It is the finding. Report it, do not exit quietly. |
| Tree root not readable | Report it as a single finding: access to the tree was lost. Name the path. |
| No company resolves, headless | Report and stop. Never resolve by recency. |
| `brain/business.md` missing | Report it. Every check that needs it is reported as not run, not as clean. |
| Drive cascade resolves nothing | Orphan path per `lib/output-contract.md`. Never leave the report in the workdir. |
| A check throws | Report that check as failed with the reason. Run the other seven. |
