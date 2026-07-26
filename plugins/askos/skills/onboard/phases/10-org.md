# Org

**What this phase does:** Fills in the department structure: eight departments, three teams each, a human owner against every one, and the routing that says where a decision goes when nobody obvious owns it. This is the first of the two phases that unlock the Workforce module.

**Time:** 20 minutes.

**Output:** `brain/org.md`, from `templates/brain/org.md` and `templates/org.template.md`.

**Reads:** both templates, `samples/funnelista-org.json` as a worked example, `brain/identity.md`, `brain/business.md`, `brain/ops.md`, and `company_members` per `lib/supabase.md`.

**Stage 6 is gated on this file.** `reference/stages.md` says a job description written without it comes out generic, which the method explicitly forbids. Every empty owner row here becomes either a hiring decision or an agent later, so an honest blank is more useful than a hopeful name.

---

## Step 1: Greet and gate

Say:

> "Org. Eight departments, three teams each, twenty-four boxes. You put a name against every one, and most of them will say 'me'. That is expected and it is the point: the boxes with nobody in them are the work that has no owner, which is exactly what the Workforce module goes after first.
>
> About twenty minutes. Type **go**."

Wait for **go**.

## Step 2: Project the people

Read `company_members` per `lib/supabase.md` and fill the People table in the projected block, leaving the projection markers in place.

Then say:

> "These are the people on the record: <names>. Anyone missing here was never added to the company record, and that is a `/provision` repair rather than something I type in. Anyone missing? Type **that is everyone**, or tell me who."

If someone is missing, note it as an open loop and carry on. Do not hand-write a row into a projected block; it disappears on the next refresh.

## Step 3: Confirm the structure

The structure is fixed: eight departments, three teams each, with three-letter codes. Do not rename, renumber, or add a department. The codes appear in ticket prefixes, Drive paths, and agent names, so changing one breaks routing everywhere it was already used.

Show the default table from `templates/org.template.md` and say:

> "This is the standard structure. Most people should use it exactly as it is, because it is what every Stage 6 skill already assumes. Type **use the default**, or tell me which department name does not fit your business and I will change the label only, not the code."

A client with genuinely different language can rename a department, but the code and the count stay. A code is permanent once work exists under it, because renaming it orphans every ticket, folder, and agent that used it.

## Step 4: Name an owner for every team

Twenty-four rows. Do not ask twenty-four questions.

Ask **one question per department**, eight in total:

> "**Marketing.** Three teams: email and cold outreach, funnels and automations, website. Who owns each one? Say 'me' for the ones that are you, and 'nobody' where nothing is happening yet."

For each row record the human owner, the AI agent, which is "none" for every row at this point, and a status of `staffed` or `gap`.

Two rules while you do it:

- **"Nobody" is a valid answer and it is the most useful one in the file.** A team with no owner is a gap; a team with a name nobody actually looks after is a lie the Workforce module will build on. Ask "does that person actually do it, or should they?" whenever an answer sounds aspirational.
- **A solo operator still fills all twenty-four rows.** Most will say "me". The exercise is worth doing anyway, because seeing twenty-four boxes with one name in them is usually the moment the client understands what the Workforce module is for.

## Step 5: Escalation routing

Six rows, and they decide what happens when an agent hits something it may not do. Ask them as one question with the list shown, then confirm each answer back:

> "Where does each of these go, and how fast? A customer complaint or refund. Money going out over a threshold you set. Anything legal or press. The site going down or data being lost. An agent hitting a rule it may not break. Something nobody obviously owns."

Then two more, one at a time:

1. "Who is the default owner when the table does not cover it?"
2. "Who covers when that person is away?"

This file says **who**. `brain/ops.md` says **how far**, in the authority ladder written during the Connectors phase. If the client starts describing limits rather than people, redirect them: those belong in the other file and are already written.

## Step 6: The agent roster and backlog

Leave the roster table empty. It holds one row per agent that exists and has run at least once, and on install day there are none. An agent someone intends to build belongs in the backlog line, not the roster.

Ask one question:

> "Of the teams you just marked as gaps, which three hurt most right now?"

Record those three team codes in the agent backlog line. `/wf-map` reads it first.

## Step 7: Draft, review, save

Fill `templates/brain/org.md`, show it as a code block, iterate until they type **looks good**, clear every `~~placeholder`, and save to `brain/org.md`.

A filled worked example lives in `samples/funnelista-org.json`. Show it if they stall on the codes.

## Step 8: Log

```
### YYYY-MM-DD - Org structure filled

- **What we worked on:** Filled all twenty-four teams with owners, set escalation routing, recorded the agent backlog.
- **Files touched:** `brain/org.md`.
- **Decisions made:** Structure: <default or the renamed departments>. Teams with no owner: <count>. Top three gaps: <codes>. Default escalation owner: <name>.
- **Open loops:** <people missing from the company record, or "none">
- **Next time do:** Audience and offer phase.
```

Then run the archive check per `lib/archive-rule.md`.

## Step 9: State update

- `phases.org.status: complete`
- `workforce_unlocked: true`
- `next_phase: audience-offer`

## Step 10: Hand off

Say:

> "Org done. Seven of nine `brain/` files, and Stage 6 now has the structure it needs.
>
> Last one is **Audience and offer**, two files: what is going on inside your customer's head, and how your signature offer is actually built. It is the longest phase in the install, about thirty-five minutes, and it is worth doing properly because every piece of copy after this pulls from it. I will offer to split it in half when we start.
>
> Type **continue** to keep going, or **pause** to stop here."
