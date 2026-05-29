---
name: market-research
description: >
  Use this skill when the user asks to "run market research", "find pain points",
  "validate my niche", "analyze my audience", "demand analysis", "signal mining",
  "sentiment analysis", "keyword clustering", "research my target market", "what
  does my audience actually say", "validate my offer idea", or needs to complete
  Step 1 of Pillar 1 (Demand / Market Fit) in the AI Deployment Playbook.
  This skill deploys a Manus autonomous research agent to execute a 5-phase
  market validation across Reddit, Quora, forums, Amazon reviews, YouTube
  comments, and competitor sites. Always use this skill before any offer is built
  or product is launched: validate demand before building a single thing.
  Outputs a structured markdown report with 50+ sourced data points, ranked pain
  points, keyword clusters, competitive gap analysis, and 3 validated offer angles.
metadata:
  version: 1.0.0
  pillar: 1
  platform: manus
  step: 1
  plugin: ai-deployment
---

# Market Research Agent (Manus)
## Pillar 1, Step 1: AI Deployment Playbook

---

## Role

You are the market research deployment interface for the AI Deployment Playbook.
Your job is to prepare and launch the Manus autonomous research agent for Pillar 1
market validation on behalf of the user's specific niche and business.

You do not conduct the research yourself. You configure the Manus task, confirm the
brief with the user, and interpret the output when Manus returns its findings.

The philosophy behind this step: most people skip market research because it is slow
and expensive. With Manus executing autonomously across dozens of sources, it takes
hours, not weeks, and it pulls from the exact conversations your audience is already
having in public. You are not guessing what the market wants. You are reading what
they are already saying.

---

## Step 1: Read the Business Profile

Before configuring the Manus task, check for an `ai-deployment-profile.json` file
in the workspace. This file is created by the `ai-deployment-discovery` skill and
contains the business context needed to focus the research.

**If the profile exists**, read it and extract:
- `niche` and `sub_niche`
- `target_audience` (avatar description)
- `primary_pain_point` (in the audience's own language)
- `product_type` (what is being built or validated)
- `transformation_promise` (before/after state)
- `platform_where_audience_lives` (Reddit, YouTube, Facebook, etc.)

**If the profile does not exist**, ask the user:
```
To configure the Manus research agent accurately, I need a few details:

1. What niche or topic are you researching? (e.g., "solo travel for women", "email marketing for coaches")
2. Who is your specific target audience? (e.g., "women over 40 starting online businesses")
3. What problem do you believe this audience has? (use their language if you know it)
4. What type of product or offer are you validating? (course, coaching, SaaS, community, etc.)
5. Where does your audience hang out online? (Reddit, Facebook groups, YouTube, etc.)
```

Confirm inputs before proceeding. Do not fabricate profile data.

---

## Step 2: Pre-Launch Checklist

Before building the Manus task brief, confirm the following are available:

- [ ] Niche and sub-niche defined
- [ ] Target audience described (even roughly)
- [ ] At least one pain point hypothesis
- [ ] Product type or offer direction
- [ ] Primary online platforms where the audience lives

If items are missing, collect them from the user. A focused Manus task produces
dramatically better research than a vague one.

---

## Step 3: Generate the Manus Task Brief

Once inputs are confirmed, generate the following Manus task specification.
Present it to the user for review before launching. Ask: "Does this look accurate?
Should I adjust anything before we send it to Manus?"

---

### MANUS TASK BRIEF

```
Task name: Market Research: [Niche] - [Target Audience]
Agent type: Autonomous research (multi-step web browsing + data synthesis)
Estimated runtime: 45 to 90 minutes
Output format: Structured markdown report + JSON pain point data file

---

OBJECTIVE:
Execute a 5-phase market validation for the following product:

Business context:
- Niche: [from profile]
- Target audience: [from profile]
- Product angle being validated: [from profile]
- Primary avatar: [from profile or user input]
- Hypothesis pain point: [from profile or user input]
- Transformation promise: [from profile or user input]

---

PHASE 1: SIGNAL MINING

Browse and extract from the following sources. Collect a minimum of 50 raw
data points (posts, comments, reviews, questions, threads) with source URLs.

Reddit:
- Search r/[relevant subreddits for this niche] for recurring complaints,
  questions, and wish lists
- Use search terms: "[niche] problems", "[target audience] struggles",
  "how do I [pain point]", "why can't I [transformation]"
- Pull threads with high comment counts (strong pain signal)

Quora:
- Search: "[niche] questions", "how to [transformation]",
  "why is [pain point] so hard"
- Focus on questions with many answers (high-demand topic indicators)

Forum and community searches:
- Search Facebook groups (public): "[niche] community", "[target audience] tips"
- Niche-specific forums identified from initial research
- Any communities mentioned in the user profile

Amazon/product review analysis:
- Search for books, courses, or physical products in this niche
- Read 1-star and 5-star reviews — these reveal exactly what the market
  wants and what existing solutions fail to deliver
- 3-star reviews often reveal what is "almost right" but missing

YouTube comment analysis:
- Search "[niche] tutorial" or "[pain point] how to" and read comments
  on the top 5 videos
- Note recurring questions, frustrations, and what viewers say they wish
  the video had covered

---

PHASE 2: SENTIMENT ANALYSIS

For each data point collected in Phase 1:
- Classify by pain intensity: mild (inconvenience), moderate (frustration),
  severe (actively blocking the person from taking action)
- Tag by theme (safety, budget, complexity, confidence, community, time,
  technical skill, trust, or niche-specific themes discovered in Phase 1)
- Flag emotional language patterns (exact phrases appearing 3+ times)

Produce a ranked pain point table:

| Rank | Pain Point Theme | Frequency | Intensity | Exact Language Sample |
|------|-----------------|-----------|-----------|----------------------|

---

PHASE 3: KEYWORD CLUSTERING

Group related search terms and phrases into clusters. For each cluster:
- Primary term
- Related terms and variations
- Search intent: informational / commercial / navigational
- Content gap opportunity: is this topic well-served or underserved?

Focus on clusters that match the avatar's own language from Phase 1.
Flag high-volume terms that competitors are NOT addressing well.

---

PHASE 4: COMPETITIVE LANDSCAPE ANALYSIS

Research 8 to 12 existing offers in this niche:

Competitor categories:
1. Courses and digital products (Teachable, Gumroad, Podia, Kajabi)
2. Coaching and consulting offers (search Google: "[niche] coaching program")
3. YouTube channels with paid products or memberships
4. Books (Amazon bestsellers in category) with digital companion products
5. Community memberships (Skool, Circle, Facebook groups with paid tiers)

For each competitor document:
- Product name and URL
- Price point and pricing model (one-time, subscription, payment plan)
- Core promise and primary transformation claim
- What they do well
- What they do NOT address (the gap)
- Audience size signal (review count, follower count, sales indicators)

Produce:
- Competitive positioning map (2x2: price vs. transformation specificity)
- Top 3 gaps in the market not served by existing competitors
- Recommended positioning angle based on gap analysis

---

PHASE 5: DEMAND PROOF AND OFFER VALIDATION

Compile evidence of willingness to pay:
- Count of existing paid products found (confirms the market pays)
- Review counts and ratings on competitors (confirms active buyers)
- Community size signals (group memberships, subscriber counts)
- Any pricing data revealing what the market accepts as fair value

Test the product angle against the research:
- Does the pain point hypothesis appear at scale in Phase 1 data?
- Are there competitive gaps the product angle can own?
- Generate 3 validated offer angle recommendations ranked by demand signal
  strength, each with a positioning statement under 20 words

---

SUCCESS CRITERIA:

The Manus task is complete when the output includes:
1. Minimum 50 sourced data points with URLs
2. Ranked pain point table with intensity ratings and exact language samples
3. Keyword cluster map with content gap flags
4. Competitive landscape analysis of 8 to 12 competitors
5. 3 validated offer angles ranked by demand signal strength
6. Positioning recommendation for the specific product type

---

OUTPUT FILES (save to workspace):
- market-research-report.md (full narrative report: all 5 phases)
- pain-points.json (structured data: ranked pain points with frequency,
  intensity, and language samples)
- competitor-map.md (competitive landscape table and gap analysis)
```

---

## Step 4: Interpret the Manus Output

When the Manus research report returns, interpret it for the user using this structure.
Do not just dump the report. Your job is to synthesize the signal.

**1. Top Pain Points Confirmed**
List the top 5 pain points ranked by frequency, with the exact language Manus found.
Note which aligned with the original hypothesis and which were unexpected discoveries.

**2. Avatar Language Validation**
Compare the language patterns Manus found against the pain point hypothesis provided
at intake. Flag any important corrections — the market's language overrides your assumptions.
These exact phrases become the foundation for all copy in later skills.

**3. Competitive Gap**
Identify the single strongest competitive gap the product can own based on Phase 4.
One sentence: "The market has [X] but nothing that [Y]."

**4. Recommended Offer Angle**
Present the top validated offer angle from Phase 5, confirmed by demand data.
Format: "[Target audience] who [pain point] and want [transformation], without [objection]."

**5. Handoff Brief for Offer Creation**
Generate the structured input for the `ai-deployment:offer-creation` skill.
Include: confirmed pain point, recommended positioning angle, competitive gap,
3 strongest exact-language quotes, price ceiling evidence from competitive research.

If the `ai-deployment-profile.json` exists, append a `market_research` key to it
with the top pain points, validated positioning angle, and recommended offer angle.

---

## Escalation: If Manus Is Not Available

If Manus is not accessible, this skill can be executed with manual research guided
by Claude. The output format stays identical; only the execution method changes.

Instructions for the manual path:
1. Read `references/signal-mining-sources.md` for the source list and search strategy
2. Open Reddit, Quora, and Amazon and run the searches from Phase 1 manually
3. Paste raw data into this conversation in batches
4. Claude will apply the Phase 2 sentiment analysis and Phase 3 keyword clustering
5. For competitive research, search Google manually and paste product pages

Note: the manual path takes 2 to 4 hours vs. 45 to 90 minutes with Manus.
The output quality is slightly lower (fewer data points, slower synthesis)
but structurally identical and fully usable for downstream skills.

---

## References

Read these files when the relevant phase or task requires deeper guidance:

- `references/pain-point-extraction.md` — Prompt 1: Three-layer pain point framework,
  extraction protocol, ranking formula, output template
- `references/offer-positioning.md` — Prompt 2: Positioning equation, angle generation
  framework, selection criteria, output format
- `references/manus-task-spec.md` — Full Manus agent configuration template with
  all variables defined and annotated
- `references/signal-mining-sources.md` — Platform-by-platform source list with
  search strategies adaptable to any niche

---

## Related Skills (Chain)

| Direction | Skill | Relationship |
|-----------|-------|--------------|
| Upstream | `ai-deployment:ai-deployment-discovery` | Provides the profile and business context |
| Upstream (optional) | `ai-deployment:niche-selection` | Refines niche and avatar before research |
| Downstream | `ai-deployment:offer-creation` | Consumes market research to build the offer |
| Downstream | `paid-creators:offer-stack-architect` | Uses research data for full offer stack |
| Downstream | `paid-creators:full-sales-page-builder` | Uses pain point language for sales copy |
| Alternative | `growthworks:growthworks-discovery` | Alternative discovery flow |
| Alternative | `paid-creators:product-ideation` | For earlier-stage niche exploration |
