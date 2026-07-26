# Phase 1: Declare safe zones

**Goal:** Interview the client, then write `projects/file-organization/safe-zones.md`. That file is the safety model for every tidy this system will ever run.

**Time:** about 15 minutes, 25 if the client needs to go looking around their own filesystem.

---

## Say this before the first question

> "This is the most boring-sounding and most load-bearing phase in the project. The file we are about to build is the fence. Every tidy reads it before it opens a single directory. If a folder is not on the allow-list, I do not open it. If a path is on the forbidden list, I stop and report rather than working around it.
>
> Five short sections, one question at a time. If you are unsure, I will offer a safe default. Be specific: an answer like 'do not touch anything sensitive' cannot be enforced. Real paths only."

---

## Section A: the allow-list

**A1.** "What is the one folder you most want cleaned up first? That becomes your primary allow-zone. The usual answer is Downloads."

Capture the exact absolute path:

- macOS: `/Users/<username>/Downloads/`
- Windows: `C:\Users\<username>\Downloads\`
- Linux: `/home/<username>/Downloads/`

If they name something else, capture it and verify it exists on disk.

**A2.** "Any other folders I should be allowed to organize? Desktop is common. My recommendation is to keep the allow-list to Downloads alone for now and add more after the first successful tidy."

Record each as an absolute path and verify each exists before adding it. A path on the allow-list that does not exist is a typo waiting to match something unintended later.

---

## Section B: the forbidden list

The forbidden list always wins over the allow-list. A path on both is forbidden.

**B1.** "Anything containing `.git/` or other version control metadata is categorically off-limits. Reorganizing files inside a repository corrupts it. Agreed?"

Default yes. Add `**/.git/` and `**/.svn/` as catch-all patterns.

**B2.** "Cloud-sync roots: iCloud Drive, OneDrive, Dropbox, Google Drive. Off-limits by default?"

Default: all of them, unless the client explicitly allow-lists one and understands why. A move inside a sync root triggers a sync event with a blast radius across every device attached to that account, and the undo story is much worse than a local move.

Detect which are installed by checking the common paths and report what you find:

- macOS iCloud: `~/Library/Mobile Documents/com~apple~CloudDocs/`
- Windows OneDrive: `C:\Users\<username>\OneDrive\` and any per-tenant variant
- Dropbox: `~/Dropbox/`
- Google Drive: `~/Google Drive/` or `G:\My Drive\`

Add the literal paths that actually exist on this machine, not the whole list.

**B3: the askOS entity tree. This one is not optional and it is not the client's call.**

Resolve the company's Drive folder per `lib/supabase.md`: `companies.drive_folder_id`, `drive_folder_url`, and the local entity tree root named `<ENTITY> <Company Name>`. Add **every one of them to the forbidden list**, never to the allow-list, and never as a carve-out.

Say why, plainly:

> "One entry I am adding myself. Your askOS entity tree, the `<ENTITY> <Company Name>` folder and its Drive counterpart, goes on the forbidden list permanently. That folder holds your client contracts, your invoices, and everything the rest of this system files there on purpose. It is already organized, by a different set of rules, and other skills depend on those paths staying exactly where they are. A tidy run reaching into it would rename signed contracts and reshuffle invoices into buckets nothing else knows how to find. There is no version of this project where that folder is a tidy target."

Add it with that reason recorded in the file. If the client asks to allow-list it later, the answer is no, and the reason is written down so future-you does not have to reconstruct it.

**B4.** "Any project, financial, or sensitive folders sitting inside a folder that is otherwise fine to touch? For example: Downloads is fine, but never `Downloads/Tax-Returns/`. Name specific paths."

If they are unsure:

> "Want me to list the subfolders inside Downloads so you can pattern-match? For each one I will tell you roughly what it holds based on the file types inside, and you tell me which go on the forbidden list."

If yes, list the subfolders and infer purpose from the extensions inside each.

---

## Section C: the never-leave rule

**C1.** "Confirm the rule: during a tidy, files move only within the same allow-zone. `Downloads/` to `Downloads/Invoices/` is fine. `Downloads/` to `Documents/` is never allowed, not even into another folder on your allow-list. Any case where you want that relaxed?"

Default: do not relax it. Moving files between top-level folders is a workflow decision, and the client makes it by hand. Tidying is organization inside a folder, not relocation between folders.

---

## Section D: approval defaults

**D1.** "For the first four weekly tidies I want per-file approval on every row I am uncertain about, meaning every low-confidence classification. After four clean weeks you can opt into approving high-confidence rows in bulk. Confirm per-file on uncertain rows for the first month."

Default yes.

**D2.** "I will never delete a file. I want that recorded in your words, not mine. Type the rule as you would say it, something like: never delete, ever, no exceptions."

Capture it **verbatim**. Quote it back before saving and confirm you have it exactly. This line goes into the file as a direct quote attributed to the client with the date.

It is not decoration. Every future tidy reads it, and a rule in the client's own words is one they recognize as theirs when the skill quotes it back during a refusal six months from now.

---

## Section E: emergency stop

**E1.** "If you type **STOP** at any point during a tidy, I halt immediately, tell you exactly what I had done up to that moment, and wait. I do not undo, retry, or continue on my own. Acknowledge that and I will record it as a rule in the file."

---

## Write the file

Use `templates/safe-zones.template.md` as the structure and fill in the real answers. Show the whole draft in a code block, let the client correct it, then save to `projects/file-organization/safe-zones.md`.

Required sections, in this order:

1. Title: Safe zones, file organization rules
2. Intro: the tidy skills load this file before opening any directory. If a directory is not on the allow-list, the skill does not open it. If a path matches the forbidden list, the skill stops and reports.
3. Allow-list: bulleted absolute paths
4. Forbidden list: bulleted absolute paths and patterns, each with a short reason, including the askOS entity tree from B3
5. Never-leave rule
6. Approval defaults
7. Hard rules quoted from the user: the verbatim never-delete line with attribution and date, and the STOP rule
8. Skill-specific carve-outs, if any
9. Revision history: one dated line, "Created. Phase 1 of onboard-file-organization."

---

## Verification

Three checks. Run all three. Do not advance until all three pass.

**Check 1: real paths, not categories.** Every allow-list and forbidden-list entry is an absolute path or a glob pattern. Not "my Downloads folder", not "anything financial". If entries read like categories, rewrite each one as the exact path on this machine.

**Check 2: the never-delete quote is present.** Scroll to the hard rules section and confirm the literal text from D2 is there as a quoted line attributed to the client with a date. If it is missing, add it now and say why: that line is load-bearing for every future tidy.

**Check 3: the entity tree is on the forbidden list.** Confirm the `<ENTITY> <Company Name>` folder and its Drive counterpart appear under forbidden, with the reason recorded, and confirm they appear nowhere on the allow-list. If this check fails, fix it before anything else in this phase is considered done.

---

## State update

In `_askos/state-file-organization.md`: stage `"1"` status to `complete`, `next_phase: 2`, `safe_zones_path` set to `projects/file-organization/safe-zones.md`, stamp `last_session`.

Append to `projects/file-organization/memory.md`: date, "Phase 1 complete. safe-zones.md created with [N] allow-list entries and [M] forbidden entries, including the askOS entity tree."

---

## Pause point

> "Phase 1 done. The fence is up.
>
> Phase 2 next, and it is the one that matters most. I will show you the exact wording of the safety rules built into the tidy skill, then we run it against a throwaway test folder. You will watch it refuse to touch a folder that is not on your list, then watch it write a plan, then you will reject that plan and we will go look at the folder together and confirm nothing moved. About 20 minutes.
>
> Type **continue** when ready."

On **continue**, load `phases/02-verify-skill-and-dryrun.md`.
