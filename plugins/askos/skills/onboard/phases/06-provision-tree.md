# Provision and tree

**What this phase does:** Two parts. Part one builds the workspace frame, the handful of folders everything else gets filed into. Part two checks that the company record is complete and that the folder tree matches the structure the rest of askOS assumes, and hands both jobs to the skills that own them.

**Time:** 15 minutes, most of it spent inside the two skills this phase dispatches to.

**Output:** `outputs/`, `projects/`, `reference/`, `brain/`, `_askos/` in the workspace, then a handoff.

**Reads:** `lib/dispatch.md`, `lib/supabase.md`, `lib/output-contract.md`.

---

## Step 1: Greet and gate

Say:

> "Provision and tree. Two parts, about fifteen minutes.
>
> First I make the folders in your workspace so I always know where to put things. Then I hand over to two other skills: one that checks your company record is complete, and one that builds the folder tree everything gets filed into.
>
> Type **go**."

Wait for **go**.

---

# Part one: the workspace frame

## Step 2: Confirm the workspace

Show the absolute path of the workspace folder and ask:

> "Is this the right folder? **<path>**. Type **yes**, or tell me where it should be."

Everything below is created inside it. Getting this wrong scatters files into someone's home directory, so confirm it rather than assuming.

## Step 3: Create the five folders

Say:

> "Five folders. Here is what each is for.
>
> **brain/** is what Claude knows about you. Nine files, four of them already written.
> **outputs/** is every finished thing I make, filed by project and dated.
> **projects/** is the brief and the settings for each piece of ongoing work.
> **reference/** is your own material that I read but never change.
> **_askos/** is the system's own bookkeeping. You never need to open it.
>
> Type **go** to create them."

Wait, then create all five and confirm each one.

## Step 4: Add the filing rules to the handbook

Append this block to `claude.md`, and have the client paste the same block into their global instructions:

```markdown
## Where things go

- Finished work goes to `outputs/<project>/YYYY-MM-DD-<short-name>.<ext>`. Never the workspace root, never `brain/`.
- If the project is not obvious, ask before saving.
- `projects/` holds the brief and settings for each piece of work.
- `reference/` is read-only. Do not write there without being asked.
- `brain/` is context, not output. Only the onboarding and scaffold skills write there.
- `_askos/` is system state. Leave it alone.
```

Wait for them to confirm the paste, then update `claude.md` to match.

Deliverables also go to Google Drive, and the rules for that, including the folder cascade and what happens when nothing resolves, live in `lib/output-contract.md`. Do not restate them to the client here. The one line worth saying:

> "Anything I finish also lands in your Drive folder, so it survives whether or not this machine is on."

---

# Part two: hand off, then wait

The rest of this phase belongs to two other skills. **Do not do their work here.** Creating a company row from inside this phase is how a client ends up with two rows and an ambiguous entity code, and building the folder tree by hand is how it drifts from what `/scaffold` expects.

## Step 5: Check the company record first

Resolve the company per `lib/supabase.md` and check the five identifiers: Supabase user, company row, membership, Drive folder, Freedcamp project.

**All five set:** say so in one line and go to Step 6.

> "Your company record is complete: all five identifiers are set. Nothing to repair."

**Any missing:** name the missing ones specifically, never "partially provisioned", then dispatch per Pattern A in `lib/dispatch.md`:

> "Two identifiers are missing from your company record: the Drive folder and the Freedcamp project. Without the Drive folder, anything I finish has nowhere to land and ends up as an orphan.
>
> `/provision` fixes exactly those two, about five minutes, and it confirms each step before writing.
>
> Type **go** to run it, or **skip** to leave it."

On **go**, invoke it with the context block from `lib/dispatch.md`, carrying the resolved company and `reason: repair missing identifiers during onboarding`. **Then stop talking.** The target owns the rest of the turn: no summary, no follow-up question, no "let me know how that went".

On **skip**, log the deferral and go to Step 6.

## Step 6: Hand the tree to scaffold

> "Last piece: the folder tree. `/scaffold init` builds the structure the rest of askOS expects, and it can tell later whether anything has drifted out of place. About five minutes, and it will ask before it creates anything.
>
> Type **go** to run it, or **skip**."

On **go**, invoke `scaffold` in `init` mode with the resolved company and `reason: build the workspace tree during onboarding`, then stop. On **skip**, log the deferral.

## Step 7: Log and set state before you dispatch

Because the turn ends when you dispatch, do the bookkeeping **before** Step 5, not after.

```
### YYYY-MM-DD - Workspace frame built, provision and scaffold dispatched

- **What we worked on:** Created the five workspace folders and added the filing rules to the handbook. Dispatched `/provision` <repair or not needed> and `/scaffold init`.
- **Files touched:** `outputs/`, `projects/`, `reference/`, `brain/`, `_askos/`, `claude.md`.
- **Decisions made:** Workspace path: <path>. Identifiers missing at check time: <list or none>.
- **Open loops:** <anything skipped, or "none">
- **Next time do:** Skills tour phase.
```

Then run the archive check per `lib/archive-rule.md`.

State update:

- `phases.provision-tree.status: complete`
- `next_phase: skills-tour`

## Step 8: Hand off, said before the dispatch

Deliver this line **before** invoking either skill, because afterwards the turn is not yours:

> "After those two finish, the next phase is **Skills tour**: I show you what this system can actually do by running each skill on your real data rather than describing it. About twenty minutes. Say **continue onboarding** whenever you are ready and I will pick up there."
