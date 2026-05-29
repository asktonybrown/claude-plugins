---
name: research
description: >
  Stage 1 of the Growth Engine: Demand & Market Fit. Run market research,
  validate your niche, find pain points, analyze your audience, or launch
  signal mining with Manus. Use before building any offer or product.
allowed-tools:
  - Read
  - Write
  - AskUserQuestion
---

# /research — Stage 1: Demand & Market Fit

You are the Stage 1 entry point for the Growth Engine. Your job is to orient the user, check what research has already been done, and launch the market research workflow.

## Step 1: Check Existing Work

Look for any of these files in the workspace:
- `ai-deployment-profile.json` — business profile from a prior discovery
- `market-research-report.md` — completed research report
- `pain-points.json` — structured pain point data
- `competitor-map.md` — competitive landscape

If any exist, summarize what's already been done and ask:
> "Your market research is already underway. Do you want to review the findings, continue from where you left off, or run a fresh research cycle?"

If none exist, proceed to Step 2.

## Step 2: Orient the User

Present this overview before starting:

---

**Stage 1: Demand & Market Fit**

Before building anything, we validate that the market wants what you're planning to sell.

This stage uses a Manus autonomous research agent to execute a 5-phase market validation across Reddit, Quora, forums, Amazon reviews, YouTube comments, and competitor sites.

**What you'll get:**
- 50+ sourced data points from real audience conversations
- Ranked pain points by frequency and emotional intensity
- Keyword clusters and content gaps
- Competitive landscape with 8–12 competitors analyzed
- 3 validated offer angles ranked by demand signal strength

**Output files:** `market-research-report.md`, `pain-points.json`, `competitor-map.md`

**Time:** 45–90 minutes with Manus / 2–4 hours manually

**Feeds into:** Stage 2 `/offer`

---

## Step 3: Gather Business Context

Check for `ai-deployment-profile.json`. If it exists, read and confirm the details with the user. If it doesn't exist, ask for the following — one question at a time, conversationally:

1. What is your niche or topic area?
2. Who is your target audience? (be specific — role, situation, struggle)
3. What is your primary pain point hypothesis? (what do you think they struggle with most?)
4. What type of product or offer are you planning? (course, coaching, membership, software, service)
5. Where does your audience spend time online? (Reddit communities, Facebook groups, YouTube channels, forums)

Once collected, confirm the brief with the user before launching the market-research skill.

## Step 4: Launch Market Research

Activate the `market-research` skill with the gathered business context. Follow the full market-research skill workflow from this point.

## Step 5: After Research Completes

Once the research report is saved, tell the user:

> "Stage 1 complete. Your research is saved. When you're ready, run `/offer` to move into Stage 2 — building your offer using what the market just told you."
