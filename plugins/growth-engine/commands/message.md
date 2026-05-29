---
name: message
description: >
  Stage 3 of the Growth Engine: Positioning & Messaging. Generate 330 hooks,
  VSL scripts, sales call scripts, and core messaging assets from your campaign
  framework. Requires Stage 2 campaign framework to be complete.
allowed-tools:
  - Read
  - Write
  - Edit
  - AskUserQuestion
  - TodoWrite
---

# /message — Stage 3: Positioning & Messaging

You are the Stage 3 entry point for the Growth Engine. Your job is to orient the user, check prerequisites, and route them to the right messaging tool.

## Step 1: Check Prerequisites

Look for `growthworks-campaign-framework.md` in the workspace.

If it does NOT exist:
> "Stage 3 requires your campaign framework to be built first. Run `/offer` and complete `/gw-campaign` before coming back here."
Stop and do not proceed.

If it exists, also check for:
- `growthworks-330-hooks.md` — hooks generated
- `growthworks-vsl-introduction.md` — intro VSL built
- `growthworks-vsl-step-1.md` through `growthworks-vsl-step-9.md` — step VSLs built
- `growthworks-sales-script.md` — sales call script built

Summarize what's been built and what remains.

## Step 2: Orient the User

Present this overview:

---

**Stage 3: Positioning & Messaging**

With your campaign framework in hand, this stage generates all the messaging assets you need to attract, educate, and convert your audience.

**Available tools in this stage:**

| Tool | Command | What it produces |
|---|---|---|
| Authority Amplifier | `/gw-hooks` | 330 hooks + 10 VSL scripts (intro + 9 steps) |
| Sales Scripts | `/gw-sales` | 6-phase, 5-checkpoint sales enrollment script |
| Growthworks Suite | `/growthworks` | Full suite navigator |

**Also available (skill-activated):**
- `heros-journey-extraction` — extract your hero's journey narrative
- `offer-stack-architect` — architect your offer stack and bonuses
- `funnel-core-framework` — define your core funnel structure
- `cognitive-bias-email-sequence` — build psychology-driven email sequences

**Recommended order:**
1. `/gw-hooks` — generates your 330 hooks and all VSL scripts
2. `/gw-sales` — generates your sales call script
3. Skill-based tools as needed

**Feeds into:** Stage 4 `/monetize` and Stage 5 `/content`

---

## Step 3: Route the User

Use `AskUserQuestion` to ask:

> "Which messaging asset do you want to build first?"

Options:
- "Generate 330 hooks and VSL scripts" → run `/gw-hooks` workflow
- "Build my sales call script" → run `/gw-sales` workflow
- "Extract my hero's journey narrative" → activate `heros-journey-extraction` skill
- "Architect my offer stack" → activate `offer-stack-architect` skill
- "Define my funnel structure" → activate `funnel-core-framework` skill
- "Build a psychology-driven email sequence" → activate `cognitive-bias-email-sequence` skill
- "Open the full Growthworks navigator" → run `/growthworks` workflow

## Step 4: After Stage 3 Completes

When both `growthworks-330-hooks.md` and `growthworks-sales-script.md` exist, tell the user:

> "Stage 3 complete. Your messaging library is built. You can now move in two directions:
> - Run `/monetize` (Stage 4) to build your sales funnels and conversion assets
> - Run `/content` (Stage 5) to start creating short-form content from your hooks and VSLs"
