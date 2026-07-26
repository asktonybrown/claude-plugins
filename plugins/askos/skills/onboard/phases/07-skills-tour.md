# Skills tour

**What this phase does:** Switches on the built-in skills askOS depends on, then shows the client what the system can do by running skills on their real data. Demonstration, not description.

**Time:** 20 minutes.

**Output:** `brain/skills-tour.md`, from `templates/brain/skills-tour.md`.

**Reads:** `templates/brain/skills-tour.md`, `reference/stages.md`, `brain/business.md`, `brain/voice.md`.

**This file is the evidence source for the Capabilities score.** `reference/4-cs-framework.md` scores C3 on skills that have run and produced something, not skills that are installed. If a run is not logged here, `/audit` cannot see it and it counts as zero. Every row you write in this phase is worth points; every demo you describe instead of running is worth none.

---

## Step 1: Greet and gate

Say:

> "Skills tour. Two parts. First we switch on the built-in skills askOS needs. Then I show you what this system does by actually running things on your own data, not by listing features. About twenty minutes.
>
> Type **go**."

Wait for **go**.

## Step 2: Switch on the built-ins

Say:

> "Open Settings, then skills. Turn on these four and leave the rest off for now:
>
> **Skill Creator**, which `/add-skill` hands off to. Without it, building your own skills does not work.
> **docx**, for real Word documents rather than markdown.
> **pptx**, for slide decks.
> **canvas design**, for anything visual.
>
> The others each cost you a little context on every session, so switch them on when you need them. Tell me when those four are on."

Wait. Then verify Skill Creator specifically, because everything custom depends on it:

> "Type **list the skills you can see right now** in this task. Skill Creator should be in the list."

If it is not, the toggle did not save; have them check again and restart the app. If it still fails, note `skill_creator_pending: true` in the `onboard:` block so `/add-skill` knows to re-check, and carry on.

## Step 3: Demonstrate, do not describe

Run each skill live. The pattern per skill is four beats:

1. Name it in both forms: the slash command and the plain English phrase.
2. One sentence on what it does.
3. **Run it on their real data** and show what came back.
4. Move on when they say so.

Two exceptions where running it now would be wrong: `/audit` produces the baseline in the Verify phase, so show the shape of its output rather than scoring twice; `/tune-up` needs a week of history, so explain it and schedule it in the Cadence phase instead.

Cover these, in this order. The canonical stage map is `reference/stages.md`; do not restate it, just say which stage each skill belongs to as you go.

| Skill | Plain English | Demo to run |
|---|---|---|
| `morning-brief` | "morning brief" | Generate today's brief from their real calendar and inbox. This is the demo that sells the whole system. Run it first. |
| `voice-writer` | "write this in my voice" | Ask what they need drafted, draft it from `brain/voice.md`, show it. |
| `audit` | "check my system" | Show the output shape only. The real score comes in the Verify phase. |
| `level-up` | "what should I improve next" | Run it. It reads what exists and names one move. |
| `tune-up` | "weekly tune-up" | Explain the five gates. Scheduled in the Cadence phase. |
| `add-skill` | "build me a new skill" | Explain it and ask what they would build first. Write their answer down; it becomes the first tune-up proposal. |
| `browse-connectors` | "what connectors do I need" | Mention it. The Connectors phase already did the urgent one. |
| `browse-skills` | "what skills should I install" | Run it and take the top recommendation only. |
| `tidy-downloads` | "clean up my downloads" | Offer the demo. It shows the plan before moving anything and never deletes. |
| `optimize` | "Claude is slow" | Explain it. A fix-when-broken skill, no demo needed. |
| The six stage routers | "/provision", "/context", "/connect", "/equip", "/operate", "/staff" | One sentence: each one tells you where you are in that stage and what to do next. Point at `reference/stages.md`. |

If a demo fails, say so plainly and name which phase to revisit. A failed demo is a finding, not an embarrassment, and it logs as `failed` in the tour file.

## Step 4: One outside recommendation

Read `brain/business.md`, then take the single strongest recommendation from `browse-skills`. One, not three; this is inside onboarding, not a dedicated session.

> "The one worth adding for your business is **<name>**, because <one clause tied to something in `brain/business.md`>. About five minutes to install.
>
> Type **install** to do it now, or **later** to leave it for the weekly tune-up."

On **later**, record it in `brain/skills-tour.md` under "Not run yet" with the reason. If `brain/business.md` is thin, skip this step and note why in the file.

## Step 5: Write the tour file

Fill `templates/brain/skills-tour.md`. Three tables matter:

- **Log**, newest first. One row per skill you actually ran this session: date, skill, stage, status of `run`, `partial`, or `failed`, one line on what it produced, and the path or URL of the artifact. **Only log what ran.** A skill you described gets no row.
- **Not run yet**, with the honest reason and what blocks it. This table is the one `/level-up` reads, so it is more useful than the log.
- **Recurring skills**, left empty for now. The Cadence phase fills it.

Leave the "Coverage by stage" table for `/audit` to fill.

Clear every `~~placeholder` before saving.

## Step 6: Log

```
### YYYY-MM-DD - Skills tour, built-ins on

- **What we worked on:** Switched on Skill Creator, docx, pptx, and canvas design. Ran <N> skills live on real data and logged each one.
- **Files touched:** `brain/skills-tour.md`, skill settings.
- **Decisions made:** First custom skill they want: <quote>. Outside plugin: <installed, deferred, or none>.
- **Open loops:** <failed demos and which phase to revisit, or "none">
- **Next time do:** Cadence phase.
```

Then run the archive check per `lib/archive-rule.md`.

## Step 7: State update

- `phases.skills-tour.status: complete`
- `next_phase: cadence`

## Step 8: Hand off

Say:

> "Skills tour done. Five of nine `brain/` files, and you have seen the system work on your own data rather than a demo account.
>
> Next is **Cadence**: the morning brief on a schedule, and the weekly tune-up. This is the phase that turns a set of skills into something that shows up without being asked. About fifteen minutes.
>
> Type **continue** to keep going, or **pause** to stop here."
