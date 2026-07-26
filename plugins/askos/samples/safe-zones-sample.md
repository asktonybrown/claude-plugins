# Safe zones: file organization rules

This is a filled example for a fictional client, Marin Vale of Bright Harbor Studio; replace every path below with your own, because an allow-list copied from someone else's machine is a fence around nothing. Anything in `{{double braces}}` is illustrative and needs your real value.

The live file this mirrors lives at `projects/file-organization/safe-zones.md` and
is written by Phase 1 of `onboard-file-organization`.

---

The tidy skills load this file **before** opening any directory. If a directory is
not on the allow-list, the skill does not open it. If a path matches the forbidden
list, the skill stops and reports rather than working around it.

This is the safety model for every file-organization run, forever. Edit it
carefully and record every change in the revision history at the bottom.

Machine: Marin's MacBook, macOS, user `marin`.

---

## Allow-list

Folders the tidy skills may read and reorganize within. Files inside an allow-zone
may move between subfolders **inside that same zone** and never across zones. See
the never-leave rule below.

Absolute paths only. A category is not a path.

- `/Users/marin/Downloads/` primary tidy target; every document a client sends lands here first and nothing ever leaves
- `/Users/marin/Desktop/` secondary target, run as `tidy-downloads desktop`; session screenshots and one-off exports pile up here between client blocks

Added in that order. Desktop went on the list only after one clean tidy of
Downloads, per the Phase 1 advice, and the revision history records the date.

---

## Forbidden list

Paths the tidy skills must never touch, even when they sit inside an allow-zone.
**The forbidden list always wins.** A path on both lists is forbidden.

### Version control

- `**/.git/` version control metadata; reorganizing inside a repository corrupts it
- `**/.svn/` version control metadata

### System

- `/System/`, `/Applications/`, `/Library/`

### Cloud sync roots

Forbidden by default. A move inside a sync root fires a sync event across every
device on the account, and the undo story is far worse than for a local move. Only
the ones actually installed on this machine are listed; Dropbox and OneDrive are
not on it, so they are not listed.

- `/Users/marin/Library/Mobile Documents/com~apple~CloudDocs/` iCloud Drive root
- `/Users/marin/Library/CloudStorage/GoogleDrive-{{WORK_EMAIL - e.g. marin@brightharborstudio.com}}/` Google Drive desktop client root, including every shared drive mounted under it

### The askOS entity tree, permanent

- `/Users/marin/BHS Bright Harbor Studio/` local askOS entity tree. Holds client contracts and invoices, filed there on purpose by other skills that depend on those exact paths. Never a tidy target.
- `/Users/marin/Library/CloudStorage/GoogleDrive-{{WORK_EMAIL}}/Shared drives/BHS Bright Harbor Studio/` the mounted Drive counterpart of the same tree. Same contracts, same invoices, same reason.
- `{{DRIVE_FOLDER_URL - e.g. https://drive.google.com/drive/folders/1r8TnQ4mLpKcW2vJhY6dEsA0xB3fGuNzC}}` the company Drive folder, `companies.drive_folder_id`, reached through the connector rather than the filesystem. Forbidden there too, so a connector-side tidy cannot do what a local tidy is blocked from doing.

Those three hold the signed contracts and the invoices. They are already
organized, by a different set of rules, and `lib/output-contract.md` resolves
every finished deliverable against them. A tidy run reaching in would rename
signed agreements and reshuffle invoices into buckets nothing else knows how to
find.

This entry was added by Phase 1 automatically, not by client choice, and it never
moves to the allow-list. If someone asks for it to be allow-listed later, the
answer is no, and the reason is written here so nobody has to reconstruct it.

### Client-specific forbidden subpaths

Folders inside an allow-zone that are still off-limits.

- `/Users/marin/Downloads/Tax-Returns/` tax documents, maintained by hand with the bookkeeper, never recategorized
- `/Users/marin/Downloads/Fireflies-exports/` client session transcripts, NDA-covered, deleted by hand at 90 days
- `/Users/marin/Desktop/Harbor-Method-v4/` the live template set Priya is redesigning; a rename in here breaks the file links inside the course

Nine forbidden entries against two allowed ones. That ratio is the point: the
allow-list is the exception you carve out, not the default you narrow down.

---

## Never-leave rule

Files moved during a tidy may only be moved **within the same allow-zone**. A file
in `Downloads/` may move to `Downloads/Invoices/`. It may never move to
`Desktop/Invoices/`, or to any other top-level location, including another folder
on the allow-list.

Tidying is organization inside a folder. Relocation between folders is a workflow
decision Marin makes by hand. Not relaxed, no exceptions requested.

---

## Destination folders

Nine destinations, fixed, created inside the allow-zone as needed. The tidy skill
does not invent others: no `Misc/`, no `Other/`, no `Various/`, no `To-sort/`. A
file that matches nothing goes to `_review/unknown/` and Marin decides.

| Destination | Holds |
|---|---|
| `Invoices/` | Invoices, bills, receipts |
| `Screenshots/` | Screen captures |
| `Photos/` | Camera and phone photos with EXIF data |
| `Reports/` | Quarterly and annual reports, analyses |
| `Installers/` | `.dmg`, `.exe`, `.pkg`, `.msi`, app installers |
| `Data-exports/` | CSV exports, JSON dumps, database extracts |
| `Contracts-and-signed/` | Signed agreements, contracts |
| `_review/duplicates/` | Files that look like duplicates of another file in the same scan |
| `_review/unknown/` | Low-confidence classifications |

### Skip-list

The same nine names, skipped by name at any level of either allow-zone before a
scan begins:

```
Invoices/
Screenshots/
Photos/
Reports/
Installers/
Data-exports/
Contracts-and-signed/
_review/
_review/duplicates/
_review/unknown/
```

Every destination sits exactly one level below the allow-zone. Without this list,
run two reads run one's output as new input, proposes moving and renaming
everything that was already filed, and the same files churn between buckets week
after week until nobody can say where anything is. The skill scans the top level
only, and it skips these names on top of that. Two guards, because this is the
failure that quietly destroys trust in the whole thing.

Skips are recorded and appear in the plan, so a folder that was skipped is visible
rather than silently absent.

---

## Approval defaults

- **First four weekly tidies, 2026-07-24 through 2026-08-21:** per-file approval for every low-confidence row. High-confidence rows may be approved in bulk with **APPROVE ALL** or through **EDIT** with a filter.
- **From 2026-08-21:** Marin may opt into bulk approval of high-confidence rows. Medium and low stay per-file.
- **Forever:** there is no always-allow mode. Every plan needs an explicit approval before anything executes.

---

## Hard rules, quoted from the client

> "you never delete anything. not a duplicate, not a screenshot, not something i obviously downloaded twice. if you think it should go, put it in _review and i will decide. i lost a signed contract to a cleanup script in 2019 and i am not doing that again."
> Marin Vale, 2026-07-24

Captured verbatim in Phase 1 Section D2, typos and lowercase included, and read
back to Marin before saving. It is quoted exactly as typed every time a tidy run
refuses a deletion, which is the whole reason it is in her words and not ours.

If the client types **STOP** during a tidy run, the skill halts immediately,
reports exactly what it had done up to that point, and waits. It does not undo,
retry, or continue on its own.

---

## Skill-specific carve-outs

Some future skill may need write access to a folder outside this allow-list. Such
carve-outs are listed here, scoped to the named skill only, and never widen what
the tidy skills may touch.

None yet. Nothing Marin has installed needs one.

---

## Revision history

One dated line per change, appended, never rewritten.

- `2026-07-24` Created. Phase 1 of `onboard-file-organization`. One allow-list entry, eight forbidden entries including the askOS entity tree.
- `2026-07-24` Added `/Users/marin/Downloads/_test-tidy/` as a temporary allow entry for the Phase 2 dry run.
- `2026-07-24` Removed the temporary `_test-tidy/` entry after the Phase 3 live run.
- `2026-07-25` Added `/Users/marin/Desktop/` to the allow-list after one clean tidy of Downloads, and `/Users/marin/Desktop/Harbor-Method-v4/` to the forbidden list in the same edit.
