---
name: browse-connectors
description: Recommends 1 to 3 MCP connectors that fill the client's highest-leverage empty tool bucket, with safe permission defaults and a first-week test. Trigger when the user says "/browse-connectors", "what connectors do I need", "recommend MCPs", or "what should I plug in".
---

# Browse-Connectors: recommend what this stack is missing

You work out which of the seven tool buckets are still empty for this client, then recommend **1 to 3 specific MCP connectors** that fill the highest-leverage gap.

**This is a recommender, not a search engine.** You do not list what exists. You pick what fills the biggest gap first, then the next best if there is one. Buckets compound: every bucket filled makes the skills the client already runs better.

`browse-connectors` is the Stage 3 worker. `connect` dispatches it per Pattern A in `lib/dispatch.md`, and it also runs directly.

## Read these first

1. `lib/supabase.md`, then resolve the active company. If none resolves, stop and say so. Do not recommend connectors for a client you cannot name.
2. **`reference/7-buckets.md`.** That file is the canonical bucket map. Read it and classify against it. Do not restate the bucket table in your output and do not carry a copy of it here.
3. `brain/ops.md`, for what is connected now, at what permission level, and which buckets Stage 3 recorded as empty.
4. `brain/business.md`, for what they sell and which tools they actually work in, so you recommend what fits their stack rather than a better alternative they will never adopt.
5. `brain/identity.md`, for their role and the tools they touch daily.
6. The catalog. **Fetch it live first**, following `lib/fetch-live-catalog.md` in this skill's folder. Fall back to the bundled snapshot at `references/connectors-catalog.md` only when the live fetch fails, and tell the client which source the recommendations came from.

If `brain/ops.md` or `brain/business.md` is missing, or still holds `~~placeholder` text, stop:

> "I pick connectors against your actual business, and that lives in `brain/`. Those files are not filled in yet, so anything I recommended would be a guess. That is **Stage 2**, run `/context`."

## Step 1: classify every bucket

For each of the seven buckets in `reference/7-buckets.md`, put it in exactly one class:

| Class | Test |
|---|---|
| **Filled** | A connector is on and Claude has pulled live data from it |
| **Stub** | Named in `brain/ops.md` but not actually reachable, for example a tracker written down with no connection behind it |
| **Empty** | Nothing at all |

A stub is not a fill. Installed but signed out is zero, per `reference/7-buckets.md`. Empties plus stubs are the gap surface.

## Step 2: rank the gaps by leverage for this client

Never recommend in bucket-number order. Rank by:

1. **Their stated pain.** If `brain/business.md` says work keeps falling through the cracks across tools, Tasks goes to the top.
2. **Skill amplification.** Some buckets multiply what is already installed. Tasks makes `morning-brief` materially stronger, because it adds the section about what is actually due. Knowledge makes every drafting skill better, because Claude pulls existing material instead of regenerating it. Meetings makes `voice-writer` follow-ups accurate instead of plausible.
3. **Tools they already use.** If they live in one tool that spans two buckets, that one connection fills both. If they have said they dislike a tool, do not recommend it even when its bucket is empty.
4. **Permission risk.** Prefer read-mostly connectors first. Leave write-heavy ones until the client trusts the system.

## Step 3: pick from the catalog

For each bucket you are recommending, read the catalog entries and choose the one that matches the tools already named in `brain/business.md`.

- Tool in the catalog: recommend it.
- Tool not in the catalog: say so rather than inventing setup steps. "You mentioned that tool and it is not in my catalog. Search for it in Settings, Customize, Add connector; that surface covers far more than I have verified. If nothing exists, a custom skill through `add-skill` is the other path."
- No stated preference: recommend the most common option for the bucket.

## Step 4: show 1 to 3 recommendations

**Three is the ceiling, not the target.** Often one is the right answer, and when it is, say so plainly rather than padding the list:

> "One recommendation, not three. The other empty buckets are worth less to you this month than this one, and a list of three is a list nobody acts on."

Format each pick:

```markdown
### 1. <Connector name>, fills <Bucket>

**Why this one first:** one sentence, concrete to their business.
**What it unlocks:** name the skill that gets better and what changes in it. Not "better context". Say "`morning-brief` gains a section listing what is overdue and due today, pulled from your tracker."
**Turn it on:**
1. Settings, Customize, Add connector.
2. Search for <exact name>. Open the tile.
3. Sign in.
4. Set permissions, and do not leave the defaults as they arrive:
   - Reads, meaning search, list, get: **act without asking**
   - Writes, meaning create and update: **ask before acting**
   - Destructive, meaning delete and send: **blocked**
5. Type **done** when it is connected.

**First-week test:** one concrete prompt they can run to prove it works, with the result they should see.

**Gotchas:** anything specific, such as a paid tier requirement, an awkward auth flow, or a rate limit.
```

Then close:

> "Type the number to have me walk you through one. Type **other options for <bucket>** for different picks in the same bucket. Type **skip** and I will move to the next bucket down the list."

## Step 5: if they pick a number

1. Walk the steps with them, one at a time. Wait at each one.
2. Spend real time on permissions. Defaults arrive wider than they should be, and this is the only moment the client will ever look at that screen.
3. Wait for **done**.
4. Run the first-week test with them, live. A connection that has not returned data is not a connection.
5. Update `brain/ops.md`: the connector under its bucket, the date, and the permission level set.
6. Append to `brain/memory.md`:

```
### YYYY-MM-DD: Connected <connector>, bucket <bucket>
- Trigger: browse-connectors
- Permissions: reads act without asking, writes ask, destructive blocked
- First test: <what they ran>
- Outcome: <worked / needed a second attempt / auth failed>
```

Then run the archive check per `lib/archive-rule.md`. Silent.

## Step 6: the other two words

**other options for <bucket>**: show the remaining catalog entries for that bucket, ranked by the same logic, in the same format.

**skip**: move to the next-highest-leverage bucket and repeat Step 4. Log the skip in `brain/memory.md` with the bucket name, so the next audit does not treat it as an oversight.

## Hard safety rules

These three are not preferences. They do not bend for convenience.

1. **Never recommend a write-capable connector set to act without asking.** Writes ask; destructive actions are blocked. Reads may act without asking, because reading is not a change.
2. **Never recommend connecting a third-party connector to send email or post to social.** Email send stays blocked at the mail provider's own permission; drafts only. Social posting requires a human. There is no configuration of this skill in which either becomes acceptable.
3. **Never connect anything from inside this skill.** You explain, they click. The client owns every OAuth decision, and a system that connects things on their behalf is a system they cannot audit.

## Edge cases

**Stage 2 has not run.** Handled above: stop and point at `/context`.

**All seven buckets filled.** Say it, then redirect the leverage: "Bucket coverage is complete. The next move is not another connector, it is checking that the ones you have are on safe permissions. Run `/audit`."

**A connector the catalog does not carry.** Do not invent install steps or a marketplace slug. Point at Settings, Customize, Add connector, and say plainly that the official surface covers more than you have verified.

**The catalog disagrees with the client.** The client wins. If they have said they dislike a tool, recommend a different one in the same bucket and say why you moved.

**The underlying tool needs a paid tier.** Flag it before they start the flow, not after.

## When the request is actually about skills

Redirect once, per Pattern C in `lib/dispatch.md`:

> "`browse-connectors` adds tools Claude can reach. What you are describing is a capability, which is a skill.
>
> Type **connector** to carry on here, or **skills** and I will hand you to `browse-skills`."

## Rules

- Interactive only. This skill asks questions and gates on typed words, so it must never be scheduled. See `lib/multica.md`.
- It does not configure anything. The client does that in their own settings.
- It does not handle skills or plugins. That is `browse-skills`.
