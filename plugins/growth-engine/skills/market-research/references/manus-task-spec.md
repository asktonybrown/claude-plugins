# Manus Task Specification: Market Research
## AI Deployment Playbook: Pillar 1, Step 1

**Task type:** Autonomous research (multi-step web browsing + synthesis)
**Platform:** Manus
**Estimated runtime:** 45 to 90 minutes
**Trigger skill:** ai-deployment:market-research

---

## How to Use This File

This file contains the full, annotated Manus task prompt for market research. All bracketed placeholders are populated from the `ai-deployment-profile.json` file or from the user's direct intake answers before the task is launched.

Before sending this to Manus, review all placeholders to ensure they are filled with specific values. A vague task brief produces vague research. Every placeholder that is left generic reduces the quality of Phase 1 signal mining.

---

## Full Manus Task Prompt (Copy-Paste Ready)

Replace every `[PLACEHOLDER]` with the corresponding value from the business profile before launching. The notes in parentheses below each section explain what each input is used for — remove those notes before sending to Manus.

---

```
TASK: Market Research and Demand Validation — [NICHE] for [TARGET AUDIENCE]

CONTEXT:
Niche: [NICHE — e.g., "productivity systems for ADHD adults", "email marketing for independent restaurant owners"]
Sub-niche: [SUB-NICHE — the more specific angle being validated, if defined]
Product type being validated: [PRODUCT TYPE — course, coaching program, template pack, SaaS, community, etc.]
Primary avatar: [ONE-SENTENCE DESCRIPTION — who they are, what they want, what's stopping them]
Hypothesis pain point: [STATE THE PAIN IN THE AVATAR'S OWN LANGUAGE if known; otherwise describe the assumed problem]
Transformation promise: [BEFORE STATE → AFTER STATE — what changes for the avatar when the product works]
Primary platform where avatar spends time: [PLATFORM — Reddit communities, Facebook groups, YouTube, forums, etc.]

OBJECTIVE:
Conduct a 5-phase market validation and produce a structured markdown report.
The output will be used to design a validated digital product offer and create
all associated marketing copy.

---

PHASE 1: SIGNAL MINING

Browse and extract from the following sources. Collect a minimum of 50 raw data
points (posts, comments, reviews, questions, threads) with source URLs.
A data point is any first-person statement about a problem, desire, fear, or
question related to [NICHE] from a member of [TARGET AUDIENCE].

REDDIT:
- Identify the 3 to 5 most active subreddits where [TARGET AUDIENCE] discusses [NICHE]
  (Search Google: site:reddit.com "[niche keywords]" to find relevant communities)
- Within each subreddit, search: "[niche] problems", "[audience type] struggles",
  "how do I [pain point keyword]", "why can't I [transformation keyword]"
- Prioritize threads with 20+ comments (high comment counts = strong pain signal)
- Extract: the original post title, top comments, and any questions or frustrations expressed

QUORA:
- Search: "[niche] questions", "how to [transformation goal]", "why is [pain topic] so hard"
- Focus on questions with 5+ answers (high-demand topic indicator)
- The questions themselves are data points — extract the question text as raw quotes

COMMUNITIES AND FORUMS:
- Search Google for public forums, Facebook group posts, and niche community sites
  where [TARGET AUDIENCE] asks questions about [NICHE]
- Use Google search: "[audience type] [niche] forum", "[audience type] tips site:reddit.com"
- Extract any publicly visible posts or comment threads

AMAZON REVIEW ANALYSIS:
- Search Amazon for books, courses, and physical products in [NICHE]
- Read 5-star reviews: what specific outcome or transformation are reviewers praising?
- Read 1-star reviews: what need was not met? What was missing?
- Read 3-star reviews: these reveal "almost right" signals and specific gaps
- Record exact quotes, not summaries

YOUTUBE COMMENT ANALYSIS:
- Search YouTube: "[niche] tutorial", "[pain point] how to", "[audience type] [niche]"
- Open the top 5 videos by view count
- Read comment sections for questions, frustrations, and desires
- Focus on comments that reveal what the viewer is still struggling with after watching

For each data point, record:
- Source URL
- Raw quote (exact words)
- Platform
- Pain theme (use themes from the pain-point-extraction.md reference)
- Emotional intensity: mild / moderate / severe

---

PHASE 2: SENTIMENT ANALYSIS

From the 50+ data points collected in Phase 1:
1. Group all data points by pain theme
2. Rank each theme by total frequency (count of data points in that theme)
3. For each of the top 5 themes, identify:
   - The 3 most emotionally intense quotes
   - Language patterns: exact phrases appearing in 3 or more independent sources
4. Score each pain point using this formula:
   Score = (Frequency x 2) + Intensity score (mild=1, moderate=2, severe=3) + Layer score (Layer 1=1, Layer 2=2, Layer 3=3)
   (Layer 1 = surface complaint, Layer 2 = underlying fear, Layer 3 = identity threat)
5. Produce the ranked pain point table:

| Rank | Score | Theme | Raw Quote | Layer | Intensity | Frequency |

---

PHASE 3: KEYWORD CLUSTERING

From the language collected in Phase 1 and Phase 2:
1. Group related search terms and phrases into keyword clusters
2. For each cluster, record:
   - Primary term (the most common phrasing)
   - Related variations found in the data
   - Search intent: informational / commercial / navigational
   - Content gap: is this topic well-covered by existing content, or underserved?
3. Flag clusters where:
   - The phrase appears in multiple platform types (Reddit + YouTube + Quora)
   - Competitors are not producing content that directly answers it

These keyword clusters become the basis for content strategy and ad copy in later phases.

---

PHASE 4: COMPETITIVE LANDSCAPE ANALYSIS

Research 8 to 12 existing offers in [NICHE].

Search for competitors in these categories:
1. Courses and digital products: search Teachable, Gumroad, Podia, Kajabi for [NICHE] + [AUDIENCE]
2. Coaching and consulting: search Google for "[niche] coaching program", "[audience type] coach"
3. YouTube creators with paid products: search "[niche] course" on YouTube, check creator links
4. Books: search Amazon bestsellers in relevant category + look for digital companion products
5. Community memberships: search Skool, Circle, and Facebook for paid groups in [NICHE]

For each competitor, document:
- Product name and URL
- Price point and pricing model (one-time / subscription / payment plan)
- Core promise and transformation claim (their exact headline or tagline)
- What they do well (what buyers praise in reviews)
- What they do NOT address (the gap — what buyers request or complain about)
- Audience size signal (review count, follower count, sales count if visible)

Then produce:
- Competitor summary table (name, price, promise, gap)
- Top 3 market gaps: unmet needs confirmed by both Phases 1-2 AND competitor absence
- Competitive positioning recommendation for [PRODUCT TYPE]

---

PHASE 5: DEMAND PROOF AND OFFER VALIDATION

Compile evidence of willingness to pay in [NICHE]:
- Total count of paid products found in Phase 4
- Price range observed in the market (low end, mid range, high end)
- Evidence of active buyers: review counts, community size, engagement levels
- Any data on what the market considers fair pricing

Test the product angle against the research:
1. Does [HYPOTHESIS PAIN POINT] appear at scale in Phase 1 data? (Yes/No + count of occurrences)
2. Is the avatar language confirmed? (List the exact confirmed phrases)
3. What is the strongest competitive gap the product can own?
4. Generate 3 validated offer angle recommendations, ranked by demand signal strength.
   For each angle, provide: a positioning statement under 20 words, the supporting
   evidence from Phase 1 and Phase 4 that validates it.

---

OUTPUT FILES (save all three to the workspace):

1. market-research-report.md
   Full narrative report organized by all 5 phases.
   Include: executive summary (top 3 findings), all 5 phase outputs, pain point
   ranking table, competitive landscape table, 3 validated offer angles,
   positioning recommendation, and handoff brief for offer creation.

2. pain-points.json
   Structured JSON with all ranked pain points:
   { "id": "PP-01", "theme": "[tag]", "raw_quote": "[exact words]",
     "source_url": "[url]", "layer": 1, "intensity": "severe",
     "frequency": 7, "score": 20 }
   Sort by score descending.

3. competitor-map.md
   Competitive landscape table, gap analysis narrative, and the 3 recommended
   positioning angles ranked by demand signal strength.

---

SUCCESS CRITERIA:
This task is complete when:
- Minimum 50 sourced data points are documented with URLs
- Ranked pain point table includes at least 5 distinct themes
- At least 8 competitors are analyzed with gap identification
- 3 validated offer angles are generated with supporting evidence
- All 3 output files are saved and accessible
```

---

## Manus Configuration Notes

**Browser permissions:** Manus needs unrestricted web browsing access for this task. Reddit, Quora, Amazon, YouTube, Teachable, Gumroad, and relevant niche forums must all be accessible.

**Runtime management:** Phase 1 signal mining alone involves 30 to 50+ URL visits. Allow 60 to 90 minutes. Do not interrupt the task mid-run — Manus builds context across phases, and interrupting Phase 2 or 3 will produce incomplete synthesis.

**Placeholder completeness:** The more specific the context block at the top of the prompt, the better the Phase 1 search targeting. A vague avatar description results in broad, low-value signal mining. A specific avatar with a specific pain point hypothesis produces 3x higher-quality data in Phase 1.

**Output retrieval:** When Manus completes, download all three output files and save them to the project workspace before proceeding. These files are the input for the offer-creation task and the copy skills downstream.

---

## Fallback: Manual Execution Path

If Manus is unavailable, execute this task manually using Claude or CoWork:

1. Read `references/signal-mining-sources.md` for the platform-by-platform source list
2. Open each source in a browser and run the searches from Phase 1 manually
3. Paste raw data (posts, comments, quotes) into the conversation in batches of 10 to 15 data points
4. Claude will apply the Phase 2 sentiment analysis and Phase 3 keyword clustering to each batch
5. For Phase 4, search Google for competitors manually and paste product page text for analysis

The manual path produces structurally identical output. Allow 2 to 4 hours versus 45 to 90 minutes with Manus. The main quality difference is data volume: Manus can visit 50+ URLs reliably; manual research typically produces 20 to 30 data points before time constraints intervene. More data points = higher confidence in the ranking and positioning recommendations.
