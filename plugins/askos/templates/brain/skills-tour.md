# skills-tour.md: What You Have Actually Run

Lives in `brain/skills-tour.md`. `/audit` reads it to score Capabilities, and `/level-up` reads it to pick your next move.

You do not fill this in from memory. Skills log themselves here after a real run.

---

## Why this file exists

Capabilities is not scored on what is installed. It is scored on what has run and produced something. An installed skill that has never fired is worth zero, and the audit has no way to know the difference unless this file says so.

Rule for every row: a skill is logged **after** it completes, with the date it ran and what came out. Never in advance, never because you intend to run it. An empty column is the honest answer and it is what tells `/level-up` where to point.

---

## Log

Newest at the top. Status is one of: **run** (completed, produced output), **partial** (started, did not finish), **failed** (errored or was abandoned).

| Date | Skill | Stage | Status | Outcome | Artifact |
|---|---|---|---|---|---|
| ~~YYYY-MM-DD | ~~skill_name | ~~1_to_6_or_cross | ~~run_partial_failed | ~~what_it_produced_in_one_line | ~~drive_url_or_path |
| ~~YYYY-MM-DD | ~~skill_name | ~~1_to_6_or_cross | ~~run_partial_failed | ~~what_it_produced_in_one_line | ~~drive_url_or_path |
| ~~YYYY-MM-DD | ~~skill_name | ~~1_to_6_or_cross | ~~run_partial_failed | ~~what_it_produced_in_one_line | ~~drive_url_or_path |

---

## Coverage by stage

Filled in by `/audit`. The stage map is canonical in `reference/stages.md`; this table only records whether each stage has been touched.

| # | Stage | Skills run | First run | Last run |
|---|---|---|---|---|
| 1 | Provision | ~~count | ~~date | ~~date |
| 2 | Context | ~~count | ~~date | ~~date |
| 3 | Connect | ~~count | ~~date | ~~date |
| 4 | Equip | ~~count | ~~date | ~~date |
| 5 | Operate | ~~count | ~~date | ~~date |
| 6 | Staff | ~~count | ~~date | ~~date |

---

## Not run yet

The list that matters more than the one above. Every installed skill with no row in the log belongs here, with the reason it has not run.

| Skill | Why not yet | Blocked by |
|---|---|---|
| ~~skill_name | ~~e.g. no CRM connected | ~~stage_or_tool |
| ~~skill_name | ~~e.g. have not needed it | ~~none |

"Have not needed it" is a valid reason. "Did not know it existed" means run `/browse-skills`.

---

## Recurring skills

Anything on a schedule. These earn Cadence points as well as Capabilities points, and only while they are actually firing.

| Skill | Schedule | Last fired | Still firing |
|---|---|---|---|
| ~~skill_name | ~~e.g. weekdays 6:30 a.m. | ~~YYYY-MM-DD | ~~yes_or_no |

A recurring skill whose last fire is more than two intervals old is broken, not idle. Say so in the next brief rather than letting it rot quietly.
