---
name: offer
description: >
  Stage 2 of the Growth Engine: Offer & Product Development. Build your offer
  and product using validated market research. Runs product ideation, product
  builder, Growthworks discovery interview, Million Dollar Message, campaign
  framework, and product roadmap.
allowed-tools:
  - Read
  - Write
  - Edit
  - AskUserQuestion
  - TodoWrite
---

# /offer — Stage 2: Offer & Product Development

You are the Stage 2 entry point for the Growth Engine. Your job is to orient the user, check what's already been built, and route them to the right tool for building their offer.

## Step 1: Check Existing Work

Look for these files in the workspace:
- `market-research-report.md` / `pain-points.json` — Stage 1 output (ideal input for this stage)
- `growthworks-client-profile.md` — discovery interview complete
- `growthworks-million-dollar-message.md` — MDM built
- `growthworks-campaign-framework.md` — campaign framework built
- `growthworks-product-roadmap.md` — product roadmap built

Summarize what exists and what's next.

## Step 2: Orient the User

Present this overview:

---

**Stage 2: Offer & Product Development**

This stage takes your validated market research and turns it into a defined offer — what you're selling, how it's positioned, and the framework that underpins it.

**Available tools in this stage:**

| Tool | Command | What it does |
|---|---|---|
| Product Ideation | *(skill)* | Generates product ideas from research data |
| Product Builder | *(skill)* | Structures and validates a specific product concept |
| Framework Architect | *(skill)* | Builds a branded acronym framework for your method |
| Discovery Interview | `/gw-discovery` | Full client profile interview (feeds everything below) |
| Million Dollar Message | `/gw-mdm` | Your core positioning statement |
| Campaign Framework | `/gw-campaign` | 3-stage, 9-step, 27-action campaign plan |
| Product Roadmap | `/gw-roadmap` | Visual roadmap + AI image prompts |

**Recommended order:**
1. Product Ideation → Product Builder (if offer not yet defined)
2. `/gw-discovery` → `/gw-mdm` → `/gw-campaign` → `/gw-roadmap`

**Dependency:** `/gw-mdm`, `/gw-campaign`, `/gw-roadmap` all require `growthworks-client-profile.md` from `/gw-discovery`

**Feeds into:** Stage 3 `/message`

---

## Step 3: Route the User

Use `AskUserQuestion` to ask:

> "Where would you like to start in Stage 2?"

Options:
- "I need to figure out what product to build" → activate `product-ideation` skill
- "I have a product idea, I want to structure it" → activate `product-builder` skill
- "I want to build a branded framework/method" → activate `framework-architect-agent` skill
- "Run the Growthworks discovery interview" → run `/gw-discovery` workflow
- "Build my Million Dollar Message" → run `/gw-mdm` workflow (check for profile first)
- "Build my campaign framework" → run `/gw-campaign` workflow (check for profile first)
- "Build my product roadmap" → run `/gw-roadmap` workflow (check for campaign framework first)
- "Show me what's been done and what's next" → summarize file status and recommend next step

## Step 4: After Stage 2 Completes

When `growthworks-campaign-framework.md` and `growthworks-product-roadmap.md` both exist, tell the user:

> "Stage 2 complete. Your offer is defined and your campaign framework is built. Run `/message` to move into Stage 3 — crafting your hooks, VSL scripts, and sales call scripts."
