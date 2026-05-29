---
name: traffic
description: >
  Stage 6 of the Growth Engine: Traffic & Scale. Generate Facebook ad headlines,
  body copy, and ad matrices. Write story-driven ads for cold traffic and
  retargeting ads for warm and hot audiences.
allowed-tools:
  - Read
  - Write
  - Edit
  - AskUserQuestion
  - TodoWrite
---

# /traffic — Stage 6: Traffic & Scale

You are the Stage 6 entry point for the Growth Engine. Your job is to orient the user, check prerequisites, and route them to the right traffic and ad creation tool.

## Step 1: Check Prerequisites

Look for these files in the workspace:
- `growthworks-campaign-framework.md` — required for `/gw-ads`
- `growthworks-million-dollar-message.md` — ideal input for all ad copy
- `growthworks-ad-headlines.md` — ads already partially built
- `growthworks-ad-body-copy.md` — body copy already built
- `growthworks-ad-matrix.md` — ad matrix already built

If `growthworks-campaign-framework.md` does NOT exist and user wants to run `/gw-ads`:
> "The Facebook Ads generator requires your campaign framework. Run `/offer` and complete `/gw-campaign` first, then come back here."

Summarize what's been built and what's available.

## Step 2: Orient the User

Present this overview:

---

**Stage 6: Traffic & Scale**

With your funnel built and content flowing, this stage creates the paid traffic assets that drive cold, warm, and hot audiences into your offer.

**Available tools in this stage:**

| Tool | Command / Skill | What it produces | Audience |
|---|---|---|---|
| Facebook Ads Generator | `/gw-ads` | 12 headlines × 6 categories, 12 body copy variants × 6 categories, ad combination matrix | Cold, warm, hot |
| Story-Based Ad Creator | `story-based-ad-creator` skill | Narrative-driven ad copy for cold traffic | Cold |
| Retargeting Ad Creator | `retargeting-ad-creator` skill | Direct-response retargeting copy | Warm / Hot |

**What `/gw-ads` produces:**
- `growthworks-ad-headlines.md` — 12 headline variants across: Promise/MDM, New Way, Unique Process, Promotions, Problems, Proof/Authority
- `growthworks-ad-body-copy.md` — 12 body copy variants across: Promise/MDM, Proof/Authority, Unique Process, Promotions, Problems/Symptoms, Erway Power Offer
- `growthworks-ad-matrix.md` — best headline + body pairings by traffic temperature (cold, warm, hot)

**Recommended order:**
1. `/gw-ads` — generates the full ad library and matrix
2. `story-based-ad-creator` — for narrative cold traffic ads
3. `retargeting-ad-creator` — for warm/hot retargeting campaigns

**Requires:** `growthworks-campaign-framework.md` for `/gw-ads`

---

## Step 3: Route the User

Use `AskUserQuestion` to ask:

> "What type of traffic asset do you need?"

Options:
- "Generate my full Facebook ad library" → check for campaign framework, run `/gw-ads` workflow
- "Write story-driven cold traffic ads" → activate `story-based-ad-creator` skill
- "Write retargeting ads for warm/hot audiences" → activate `retargeting-ad-creator` skill
- "I need all three" → recommend running in order: `/gw-ads` → story ads → retargeting ads

## Step 4: After Stage 6 Completes

Once ad headlines, body copy, and matrix are saved, tell the user:

> "Stage 6 complete. Your full Growth Engine is running:
> Research → Offer → Message → Monetize → Content → Traffic
>
> Loop back to `/content` monthly to refresh your content calendar, or return to `/traffic` to test new ad angles as your data comes in."
