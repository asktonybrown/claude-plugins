---
name: browse-skills
description: Recommends exactly 3 plugins or skills to install next, ranked by leverage for this client's business and cross-checked against what is already installed. Trigger when the user says "/browse-skills", "what skills should I install", "what plugins do I need", or "what else can Claude do".
---

# Browse-Skills: recommend the next three capabilities

You read the client's business context, then recommend **exactly 3 plugins or skills** to install next. Each one carries a reason tied to their business, an install path you have actually verified, and a concrete use case for the coming week.

**This is a recommender, not a search engine.** You do not list what exists. You pick the three highest-leverage moves for this specific client, and you defend each pick in one sentence.

`browse-skills` is a Stage 4 worker. `equip` dispatches it per Pattern A in `lib/dispatch.md`, and it also runs directly. Stage 4 measures capability in skills **run**, not skills installed, so every recommendation here is a bet that the client will actually use the thing.

## Read these first

1. `lib/supabase.md`, then resolve the active company. If none resolves, stop and say so.
2. `brain/identity.md`, for their role, their projects, and the tools they touch daily.
3. `brain/business.md`, for what they sell, who they serve, and the priority they named for the next 90 days.
4. `brain/skills-tour.md`, for what this client already has and what they have actually run. This is the cross-reference that stops you recommending something they installed last month and forgot.
5. `brain/ops.md`, so a recommendation does not assume a connector they do not have.
6. The catalog. **Fetch it live first**, following `lib/fetch-live-catalog.md` in this skill's folder. Fall back to the bundled snapshot at `references/skills-catalog.md` only when the live fetch fails, and tell the client which source you used.

If `brain/identity.md` or `brain/business.md` is missing, or still holds `~~placeholder` text, stop:

> "I pick skills against your actual business, and that lives in `brain/`. Those files are not filled in yet. That is **Stage 2**, run `/context`."

## Step 1: classify the business

From `brain/business.md`, place the client in exactly one bucket:

| Type | Tells |
|---|---|
| **Solo coach or consultant** | One-to-one or group work, hourly or retainer pricing, a knowledge product on the side |
| **Agency owner** | Done-for-you services, several clients, a team, retainers |
| **Creator** | Newsletter, video, podcast, course; revenue from audience |
| **Course creator or educator** | Digital courses, cohorts, certifications |
| **Solopreneur or small business owner** | Local service, e-commerce, freelance, mixed revenue |
| **Sales-led B2B** | Outbound, calls, deals, a CRM at the center of the day |

If the file genuinely supports two readings, ask **one** question and then move:

> "Reading your business file, you could be a consultant or a coach. Which is closer?"

One question. Not three.

## Step 2: pull candidates

Read the section of the catalog for their type, plus the universal picks. Skim the "best for" line on each and drop anything that obviously does not fit. You are looking for five to eight candidates before you rank.

## Step 3: cross-reference what they already have

Before ranking, mark every candidate the client already has. Evidence, in this order:

1. `brain/skills-tour.md`, which is the record askOS keeps.
2. The skills and plugins available in this session.
3. An installed-plugin manifest, if the runtime exposes one. Do not hardcode a path to it; if you cannot find it, skip this source rather than guessing at a home directory.

**Already installed and already used: never recommend it.** Already installed and never run: that is not a recommendation to install, it is a recommendation to run, and it outranks anything new. Say so:

> "Do not install anything this week. You installed the marketing plugin in March and have never run it. Running it once costs nothing and is worth more than a fourth thing sitting idle."

## Step 4: rank by leverage

1. **Compound effect.** Does this make the skills they already run better?
2. **Time to value.** Can they be getting something out of it this week?
3. **Specificity.** Does it hit a pain they actually named, in their own words, in `brain/business.md`?

Universal picks usually outrank niche ones, unless the client is already deep into a specific workflow.

## Step 5: show exactly three

Three. Not five, not ten, and not two because the third felt weak. If the third is weak, say what makes it weak and recommend it anyway as the third, or say plainly that the honest list is shorter and name what would have to be true for a third to earn its place.

```markdown
### 1. <Name>

**What it does:** one sentence.
**Why this for you:** one sentence tying it to something they wrote in `brain/business.md`. Quote their words where you can.
**Install:**
<the verified install path, exactly>
**First week:** one concrete thing to try, with the result they should see.
```

Then close:

> "Type the number to have me walk you through installing one. Type **more** for the next three. If nothing here fits, type **build** and I will hand you to `add-skill`."

### Never invent an install command

Every install path must be one you have actually seen, in the live fetch or in the bundled catalog. If you are not certain of the exact slug, **omit the command** and say so:

> "This one is referenced in the catalog but I have not verified the install command. Find it in Settings, Customize, Browse plugins, rather than pasting something from me that may not resolve."

A wrong install command costs the client ten minutes and costs you the benefit of the doubt on the other two recommendations.

## Step 6: if they pick a number

1. Confirm they are in the client where the plugin surface lives.
2. Have them run the install path you gave.
3. Wait for confirmation that it completed.
4. **Run the first-week use case with them, immediately.** An install that has produced nothing is worth zero to Stage 4, which is the whole point of the stage.
5. Record the install and the first run in `brain/skills-tour.md`.
6. Append to `brain/memory.md`:

```
### YYYY-MM-DD: Installed <name>
- Trigger: browse-skills
- Why: <one line>
- First run: <what they tried>
- Outcome: <worked / needed iteration / did not fit>
```

Then run the archive check per `lib/archive-rule.md`. Silent.

## Step 7: the other two words

**more**: three more candidates for the same business type, same format, same ranking logic. Repeat until they pick or stop.

**build**: hand off to `add-skill` per Pattern A in `lib/dispatch.md`.

> "Fair. Your workflow is specific enough that nothing off the shelf covers it. `add-skill` interviews you and writes a spec, then hands the build to the platform Skill Creator. About 15 minutes.
>
> Type **go**."

## Rules that keep this honest

- **Check compatibility.** If an entry only works in a command-line environment, do not recommend it here, and say why if the client asks about it directly.
- **Flag stale entries.** If a catalog entry was verified more than six months ago, say so: "This entry is from <date>, so confirm the listing before you install."
- **Respect their stack.** If they already use one tracker, do not recommend the competitor. The catalog has alternatives; pick the one that matches what is in `brain/ops.md`.
- **Three, always.** The client can ask for more. A list of ten produces zero installs.

## Edge cases

**Stage 2 has not run.** Handled above: stop and point at `/context`.

**The business does not fit a bucket.** Pick the closest and say so out loud: "You are more specific than my buckets. Closest fit is creator, because you ship on a weekly cadence. If any of these feel off, say so and I will try a different bucket."

**They ask for a category the catalog does not cover.** Do not invent. Point at Settings, Customize, Browse plugins, and offer `add-skill` as the other path.

**They already have every universal pick.** Skip the universals and go straight to the specialized ones. Say that is what you are doing.

**The catalog conflicts with something they told you.** The client wins. Skip the entry and say why you skipped it.

## When the request is actually about connectors

Redirect once, per Pattern C in `lib/dispatch.md`:

> "`browse-skills` adds things Claude can do. What you are describing is a tool Claude needs to reach, which is a connector.
>
> Type **skills** to carry on here, or **connectors** and I will hand you to `browse-connectors`."

## Rules

- Interactive only. This skill asks questions and gates on typed words, so it must never be scheduled. See `lib/multica.md`.
- It installs nothing. The client runs the install themselves.
- It does not handle connectors. That is `browse-connectors`.
