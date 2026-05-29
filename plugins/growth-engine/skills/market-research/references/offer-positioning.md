# Prompt 2: Offer Positioning
## AI Deployment Playbook: Market Research Reference

**Skill:** market-research
**Platform:** Manus (primary), Claude/CoWork (fallback)
**Purpose:** Translate market research findings into validated offer positioning angles

---

## What Positioning Is (and Isn't)

Positioning is not about being the best. It is about being the most obviously right choice for a specific person with a specific problem.

Strong positioning answers one question in the buyer's mind before they even finish reading your headline: "This is exactly what I've been looking for." Weak positioning makes the buyer think "this seems like it might be helpful."

The market research phase produces the raw data. This prompt translates that data into a tested positioning angle that becomes the spine of your offer, your sales page, and every piece of marketing you create.

---

## The Positioning Equation

A strong offer position answers three questions simultaneously:

**1. What does your avatar want most?**
Pull this from the top-ranked pain points in Prompt 1. Use their exact language, not a cleaned-up version of it.

**2. Why haven't they gotten it yet?**
This is the gap your competitors are failing to fill. Pull this from the Phase 4 competitive landscape analysis. The gap is the space between what the market wants and what existing solutions deliver.

**3. Why can YOUR product deliver this better than anyone else?**
This is your proof and authority claim. It is built from the creator's unique background, methodology, story, or positioning — not from generic claims of quality or value.

The positioning statement that emerges from this equation becomes the core of your sales page headline, your VSL hook, and your ad copy. Everything downstream derives from it.

---

## Three Core Positioning Angles

After Manus completes the research, your job is to generate three positioning angles and test each against the data. Present all three to the skill user and help them select the strongest one based on the selection criteria below.

Each angle represents a different answer to the positioning equation. All three may be viable; the research data reveals which one is most supported by demand signals.

---

### Angle A: "The System Angle" (Speed + Certainty)

**Core logic:** The avatar's primary pain is not lack of information — it is lack of a clear, executable path. They know what they want to achieve but feel overwhelmed by the steps, the options, or the sequence. Your product solves this by giving them a step-by-step system that removes the guesswork.

**Positioning statement template:**
"The [specific timeframe] system that takes [avatar] from [current painful state] to [desired outcome], without [main objection or fear]."

**Headline direction template:**
"Finally: A step-by-step [system/roadmap/framework] for [avatar] who want [transformation] in [timeframe] — even if [most common objection]."

**Strongest when the research shows:**
- High frequency of "I don't know where to start" or "I don't know what to do next" signals
- Planning paralysis language in Phase 1 data
- Competitors that offer information but not structured execution paths
- Time-locked statements ("I've been trying for years") in the pain point data

---

### Angle B: "The Identity Angle" (Permission + Belonging)

**Core logic:** The avatar's deepest pain is not a practical problem — it is an identity-level belief that this outcome isn't available to someone like them. The product positions itself not as a tool but as proof that the transformation is possible for this specific person, and as a community of people who are already doing it.

**Positioning statement template:**
"[Product name] is not just [category]. It is your permission to [identity-level transformation] — designed specifically for [avatar description]."

**Headline direction template:**
"You were always [identity the avatar wants to claim]. [Product name] gives you the [system/roadmap/community] to prove it."

**Strongest when the research shows:**
- Layer 3 pain signals: "People like me don't do this," "Maybe this isn't for me"
- Belonging language: "I don't want to stand out," "Will I fit in there?"
- Self-permission denials in Reddit/forum posts
- Competitors that serve a generic audience with no identity-specific positioning

---

### Angle C: "The Safety Angle" (Trust + Risk Removal)

**Core logic:** The avatar's primary blocker is fear — of failure, of wasting money, of making mistakes, of judgment from others. They want the outcome but won't move until they feel safe doing so. Your product positions itself as the low-risk, high-certainty path that removes the fear barrier.

**Positioning statement template:**
"The only [category] built specifically for [avatar] who want [outcome] without [primary fear]."

**Headline direction template:**
"How [specific number] of [avatar type] [achieved transformation] — without [specific fear], [specific risk], or [specific objection]."

**Strongest when the research shows:**
- High-frequency fear language: "I'm afraid," "I don't want to," "What if something goes wrong"
- Abandonment signals: people who tried before and stopped because of fear
- Severe intensity ratings on safety or risk-related pain points
- Competitors that do not directly address the fear dimension in their positioning

---

## Positioning Selection Criteria

After Manus returns the research report, select the primary positioning angle using these four tests in order:

**Test 1: Frequency**
Which pain theme appeared most often in Phase 1 data? Map the dominant theme to its corresponding angle:
- Overwhelm / planning paralysis signals → Angle A
- Identity / belonging signals → Angle B
- Fear / safety / risk signals → Angle C

**Test 2: Intensity**
Which pain points scored highest on Layer 3 intensity? If Layer 3 identity signals are present at all, consider Angle B regardless of frequency — identity-level positioning has conversion power that frequency alone doesn't predict.

**Test 3: Competitive gap**
Which angle has the least competitor coverage in Phase 4? The strongest position is not just what your audience wants most — it is what your audience wants most that no one else is currently delivering well.

**Test 4: Creator alignment**
Which angle does the product creator feel most confident and authentic delivering? Positioning that doesn't match the creator's genuine story and strengths will feel hollow in the copy. Present all three angles and ask: "Which of these feels most true to your brand and experience?"

---

## Validated Positioning Output

Deliver the positioning selection to the user and to the offer-creation task in this format:

```
POSITIONING BRIEF FOR OFFER CREATION
-------------------------------------
Brand / Product name: [from profile]
Selected angle: [A / B / C — The System / Identity / Safety Angle]
Primary positioning statement: "[Exact statement using the template above]"
Core differentiation: [One sentence explaining the competitive gap this angle owns]
Headline direction: "[Draft headline from selected angle]"
Supporting evidence from research:
  - [Data point 1 from Phase 1 pain signals confirming this angle]
  - [Data point 2 from Phase 1 confirming this angle]
  - [Competitive gap from Phase 4 confirming this angle is unowned]
Secondary angle (backup): [Second-ranked angle with one-sentence rationale]
Avatar language to use in copy: [3 to 5 exact phrases from Phase 1 data in the avatar's own words]
```

This brief feeds directly into the offer-creation Manus task and into the `paid-creators:full-sales-page-builder` skill for copy creation.

---

## Common Positioning Mistakes to Avoid

**Being general to appeal to more people:** Broader positioning reaches more people and converts fewer of them. Specific positioning that speaks to one person perfectly will outperform broad positioning that speaks to everyone adequately.

**Inventing language the avatar doesn't use:** Copy built on your assumptions about how the audience talks performs far worse than copy built on their exact words. The research exists to prevent this. Use the raw quotes directly.

**Picking the angle you like instead of the angle the data supports:** Creators often prefer the identity angle because it feels more meaningful. The data may show the system angle converts better for their specific audience. Follow the data, then confirm with creator alignment.

**Trying to use all three angles at once:** Pick one primary angle and build the entire offer around it. Use secondary angles only in specific places (email subject lines, ad variations, retargeting). One clear position beats three diluted ones.
