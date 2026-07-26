# Connectors

**What this phase does:** Walks all seven tool buckets, records what the client actually uses in each, then switches on the two must-haves, Google Calendar and Gmail, with permissions that cannot send or delete anything.

**Time:** 20 minutes.

**Output:** `brain/ops.md`, from `templates/brain/ops.md`.

**Reads:** `templates/brain/ops.md`, `reference/7-buckets.md`, `brain/business.md`.

---

## Step 1: Greet and gate

Say:

> "Connectors. Every business runs on seven kinds of tool, even if you have never thought of them that way. I will walk all seven, you tell me what you use, then we switch on your calendar and email. About twenty minutes, mostly clicking.
>
> Type **go**."

Wait for **go**.

## Step 2: Walk all seven buckets

`reference/7-buckets.md` is canonical: the bucket names, what each covers, what each unlocks, and the exact question to ask. Read it and use its questions verbatim. Do not restate the bucket list here and do not invent an eighth.

**Ask one bucket per message.** Seven messages, seven answers. Do not batch them into a list, because a list gets one lazy answer covering two buckets and five blanks.

For every answer, record the tool name, not the category. If a bucket is genuinely empty, write "none" rather than leaving it blank: the audit needs to tell the difference between empty and unanswered.

Comms is one bucket covering both email and team chat. Ask about both in that one message, per the wording in the reference.

## Step 3: Switch on Calendar

Say:

> "Two must-haves first. Calendar, then email.
>
> Open Settings, then connectors, then add a connector. Find Google Calendar, click connect, sign in, read what it asks for, and allow it. Tell me when it is connected."

Wait. Then set the permissions:

> "Now the permissions. Same screen, under the calendar connection:
>
> Reading your events: act without asking.
> Creating or changing an event: ask first.
> Deleting an event: blocked.
>
> Tell me when those are set."

Wait, then test it: ask for every event today and tomorrow. A bucket counts as reachable only when live data actually comes back. Installed and signed out is zero.

## Step 4: Switch on Gmail

Same shape:

> "Now Gmail. Settings, connectors, add a connector, find Gmail, connect, sign in, allow. Tell me when it is done."

Wait. Then:

> "Permissions, and this one matters more:
>
> Searching and reading email: act without asking.
> Creating a draft: ask first.
> Sending: blocked.
> Deleting or archiving: blocked.
>
> Tell me when those are set."

Wait, then test it: list five recent unread emails with sender, subject, and date, read only.

**The permission shape is the same for every connector, now and later.** Reads act without asking. Writes ask first. Sends and deletes are blocked. `reference/4-cs-framework.md` deducts five points from Connections for any connection that can send or delete unsupervised, and that is a safety finding rather than a preference.

## Step 5: The quarterly review

Say:

> "Permissions drift. New tools get added, apps update, and a year later something can send email that you never meant to let send email. I can put a thirty-minute reminder on your calendar for the first Saturday of January, April, July, and October to review them. Type **yes** to create it, or **skip**."

On **yes**, show the event details first, then create it: title "askOS connector review", 9 a.m., 30 minutes, with a note saying to open the connector settings, review everything set to act without asking, remove what is unused, and check for new connector types.

`reference/4-cs-framework.md` awards a point or two for exactly this, so it is worth the thirty seconds.

## Step 6: Fill the file

Build `brain/ops.md` from `templates/brain/ops.md`:

- One row per tool in each of the seven bucket tables, with the permission level and a short note.
- The **Destinations** block is projected from Supabase per `lib/supabase.md`. Fill it from the company row and leave the projection markers in place. A blank identifier means the company was never fully provisioned, which is a `/provision` repair job, not something to type in by hand.
- The **authority ladder**: ask three questions, one at a time. "What should I be able to do without asking?" "What should I always run past you first?" "What should I never do at all?" Their answers, not the template examples.
- The **escalation defaults** table can stay as shipped. Ask only for the name of the person who gets escalations and how they want to be reached.
- The **measurement** section: ask what counts as finished, and what they check weekly.

Show as a code block, iterate until they type **looks good**, clear every `~~placeholder`, and save.

**Never write an API key into this file**, or into any file in `brain/`. Not in a table, not in a note, not temporarily. Keys live in the secret store and are referenced by name.

## Step 7: One recommendation, not five

Read `brain/business.md`, look at which buckets came back "none", and name the single highest-leverage gap. Leverage is impact times frequency, so a small fix to something that runs daily beats a large fix to something that runs twice a year.

> "The gap worth filling next is **<bucket>**. You said <quote from business.md>, and connecting <tool> would mean <one concrete thing that changes, in terms of something they already do>.
>
> Type **add it** to do it now, about five minutes, or **later** to leave it for `/browse-connectors`."

On **later**, record it under "Connectors I want next" in `brain/ops.md`. On **add it**, walk the same connect-and-permission flow as above.

If `brain/business.md` is thin, skip this step. Do not manufacture a recommendation.

## Step 8: Log

```
### YYYY-MM-DD - Connectors mapped, calendar and email live

- **What we worked on:** Walked all seven buckets. Connected Google Calendar and Gmail with reads allowed, writes gated, sends and deletes blocked.
- **Files touched:** `brain/ops.md`, connector settings.
- **Decisions made:** Tools by bucket: <summary>. Buckets still empty: <list>. Quarterly review: <created or skipped>.
- **Open loops:** Connectors to add next: <list>.
- **Next time do:** Provision and tree phase.
```

Then run the archive check per `lib/archive-rule.md`.

## Step 9: State update

- `phases.connectors.status: complete`
- `next_phase: provision-tree`

## Step 10: Hand off

Say:

> "Connectors done. Four of nine, and I can now see your calendar and inbox without being able to send or delete anything.
>
> Next is **Provision and tree**: the folders in your workspace, then the company record and the folder structure that everything you produce gets filed into. About fifteen minutes, and most of it is me handing off to two other skills while you watch.
>
> Type **continue** to keep going, or **pause** to stop here."
