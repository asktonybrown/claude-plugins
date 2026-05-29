# Signal Mining Sources
## AI Deployment Playbook: Market Research Reference

**Purpose:** Platform-by-platform source list with search strategies adaptable to any niche.
Used by the Manus agent during Phase 1 of market research, and by the manual fallback path.

---

## How to Use This File

This reference provides the search strategy for every major platform where audiences discuss their problems publicly. The specific search terms are variables — replace `[niche]`, `[audience type]`, and `[pain keyword]` with the values from the `ai-deployment-profile.json` before running.

The platforms are organized into three tiers based on signal quality and accessibility. Start with Tier 1 and work down. In most niches, Tier 1 alone will produce 40+ data points. Tier 2 and 3 fill gaps and provide competitive intelligence.

---

## Tier 1 Sources: Highest Signal Density

These platforms produce the most emotionally raw, first-person pain expressions. People come here to vent, ask for help, and describe their struggles without the filtering that happens in professional or branded contexts. Prioritize these first.

### Reddit

Reddit is the highest-yield platform for pain point research in most niches because conversations are public, searchable, and written by people genuinely trying to solve problems.

**How to find the right communities:**
Search Google: `site:reddit.com "[niche keywords]"` to identify active subreddits.
Search Google: `site:reddit.com "[audience type] problems"` to find discussions directly.

**Within each relevant subreddit, search for:**
- "[niche] help" or "[niche] advice"
- "[audience type] struggles" or "[audience type] frustrated"
- "how do I [pain point keyword]"
- "why can't I [transformation goal]"
- "I've been trying to [desired outcome] for [time period]"
- "does anyone else [experience this problem]"

**Thread selection criteria:**
- Prioritize threads with 20+ comments (high engagement = widespread pain)
- Look for posts where the OP describes a specific, emotional situation rather than a general question
- The title itself is often a perfectly formed pain point in the avatar's exact language

**Data extraction focus:**
- The original post body (the problem description)
- Top-voted comments (often reflect shared experience)
- Reply comments where people say "same here" or describe their own version of the problem

---

### Quora

Quora contains high-intent questions from people who are actively researching a problem. The question text itself is the data point — it reveals exactly how the audience frames their problem when they are looking for help.

**Search strategies:**
- "[niche] how to"
- "why is [pain topic] so hard"
- "how do I [transformation goal] as a [audience type]"
- "best way to [desired outcome] for [audience type]"
- "[audience type] [niche] tips"
- "[niche] [common objection]" (e.g., "without spending a lot of money")

**Selection criteria:**
- Questions with 5+ answers (high-demand topic indicator)
- Questions that have been viewed 1,000+ times (if visible)
- Questions phrased in first-person ("How do I...") vs. third-person ("How does one...")

**Data extraction focus:**
- The question text verbatim (this is the avatar's exact language for their pain)
- Top-voted answer content (what the market believes is the solution)
- Comments on answers where people push back or add nuance (reveals deeper complexity)

---

### Amazon Reviews

Amazon reviews are the most under-used research source and one of the most valuable. People write honest, detailed assessments of what worked and what didn't — which is exactly what you need to identify competitive gaps and unmet desires.

**How to find relevant products:**
- Search Amazon for books in the niche category
- Search Amazon for physical products that address the same underlying pain
- Search Amazon for courses or guides if any are listed there
- Use Amazon's "Customers also bought" to find adjacent products

**Review mining by star rating:**

**5-star reviews:** What transformation is the reviewer celebrating? What specific outcome are they praising? This reveals what the market values most — the promises your product can echo.

**1-star reviews:** What need was not met? What was the reviewer hoping for that they didn't get? This is your competitive gap research done for you — the market is telling you exactly what doesn't exist yet.

**3-star reviews:** These are the most strategically valuable. Three-star reviewers say "it was good, but..." and that "but" is the gap. This is the "almost right" signal that reveals the exact improvement the market wants.

**Data extraction focus:**
- Exact phrases reviewers use to describe their pain, desire, or disappointment
- Specific features or components they say are missing
- Language patterns that appear across multiple reviews independently

---

## Tier 2 Sources: Targeted Community Signals

These sources require more navigation but produce higher-context signals from the most engaged segment of the audience.

### Facebook Groups (Public, Searchable via Google)

Facebook group interiors require login, but many posts and snippets are indexed by Google.

**Search strategies:**
- `site:facebook.com/groups "[niche]"` (Google search)
- `site:facebook.com "[audience type] tips"` (Google search)
- `"[audience type] [niche] group"` (Google search — finds group names and descriptions)

**What to collect:**
- Any publicly indexed post snippets from group discussions
- Group names and descriptions (reveal exactly how the audience self-identifies)
- Pinned posts or group rules (often describe the community's shared pain or mission)

### YouTube Comment Sections

YouTube comments reveal what the audience is still struggling with after consuming educational content. This makes them particularly valuable — you're seeing the gap between what's available and what the audience still needs.

**Search strategies:**
- "[niche] tutorial for beginners"
- "[pain point] how to fix"
- "[audience type] [niche] guide"
- "how I [transformation] as a [audience type]"

**Selection criteria:**
- Top 5 videos by view count for each search term
- Videos from creators who are not already selling a competing product (to avoid self-promotional comment bias)

**Data extraction focus:**
- Comments phrased as questions (still-unsolved pain)
- Comments that say "I tried this and it didn't work because..."
- Comments that say "What I really wanted to know was..."
- Any comment thread where multiple people agree on a shared struggle

### Niche-Specific Forums and Communities

Many niches have active communities outside of Reddit. These often have the most concentrated audience and the most candid conversations.

**How to find them:**
- Google: "[niche] forum"
- Google: "[audience type] community"
- Google: "[audience type] [niche] discussion board"

**Examples by niche type:**
- Business / entrepreneurship niches: Warrior Forum, Digital Point, Indie Hackers, Product Hunt discussions
- Health and wellness niches: condition-specific forums, patient communities
- Creative niches: DeviantArt, Stack Exchange, creator-specific Slack communities
- Professional niches: LinkedIn groups (use Google to surface public LinkedIn discussions)

---

## Tier 3 Sources: Demand Validation and Competitive Research

These sources are used primarily for Phase 4 (competitive landscape) and Phase 5 (demand proof). They confirm that the market pays for solutions in this niche and reveal what the current best options are missing.

### Teachable / Gumroad / Podia / Kajabi Marketplaces

**Search strategies (use each platform's native search):**
- "[niche]"
- "[niche] + [audience type]"
- "[transformation goal]"
- "[pain keyword] + solution"

**For each product found, capture:**
- Product name and URL
- Price (one-time, subscription, or payment plan)
- Core promise (the headline or tagline on the sales page)
- Reviews or testimonials (if visible)
- What's missing (any buyer complaints, 1-to-3 star reviews)

### Google Search for Coaching and Consulting Offers

**Search strategies:**
- "[niche] coaching program"
- "[audience type] coach"
- "[transformation goal] consultant"
- "best [niche] course"

**What to capture:**
- Homepage headline (their positioning statement)
- Price (if listed)
- Who they serve (their stated audience)
- What they promise (their stated transformation)

### Etsy (for Template, Workbook, and Planner Competitors)

Etsy is underused for digital product research. It surfaces low-price template and workbook competitors that reveal what people are willing to pay for a more accessible version of the solution.

**Search strategies:**
- "[niche] planner"
- "[audience type] workbook"
- "[pain point] template"
- "[transformation goal] checklist"

---

## Source Priority Matrix

Use this to allocate research time when the full source list cannot be completed.

| Source | Time investment | Signal quality | Manus accessibility | Use for |
|--------|----------------|----------------|--------------------|---------|
| Reddit | Medium | Very high | High | Pain signals, Phase 1 |
| Quora | Low | High | High | Pain language, Phase 1 |
| Amazon reviews | Low | Very high | High | Gaps + Phase 4 |
| YouTube comments | Medium | High | Medium | Pain depth, Phase 1 |
| Niche forums | Medium | Very high | Medium | Pain signals, Phase 1 |
| Teachable/Gumroad | Low | High | High | Competitor data, Phase 4 |
| Facebook groups | High | Very high | Low | Pain signals (supplement only) |
| Google / coaching | Low | Medium | High | Competitor data, Phase 4 |
| Etsy | Low | Medium | High | Competitor data, Phase 4 |

**For Manus:** Prioritize High accessibility sources first. If runtime allows, supplement with Medium accessibility sources. Facebook groups require login and should be approached via Google-indexed content only.

---

## What Counts as a Valid Data Point

Not every piece of text found during research is a useful data point. A valid data point must:

1. Come from a real person (not branded content, product descriptions, or editorial articles)
2. Express a first-person problem, desire, fear, or question
3. Contain specific language about the experience, not vague general statements
4. Be from someone who matches the target avatar description

**Valid examples:**
- "I've been trying to [do X] for two years and I still can't figure out why [Y keeps happening]."
- "Does anyone else feel like [audience identity statement]? I can never seem to [desired outcome]."
- "This was helpful but I still don't understand how to [specific remaining problem]."
- "I gave up on [niche] because [specific fear or obstacle]."

**Not valid:**
- Marketing copy or brand statements ("Our product helps you achieve...")
- Generic editorial statements ("Many people struggle with...")
- Questions that don't reveal specific pain ("What is a good [niche] resource?")

When in doubt, ask: does this quote reveal what a specific person is feeling right now? If yes, it is a valid data point.

---

## Signals That Indicate Exceptional Pain (Flag These)

When any of these patterns appear in the data, flag them as priority findings regardless of their frequency score. They indicate the highest-value research signals:

**Repeated identical phrasing across independent platforms:** If the same phrase appears on Reddit, in a YouTube comment, and in an Amazon review independently, the market has taught itself this language. This phrase belongs in your headline.

**Long time investment with no results:** "I've been trying for [months/years]..." combined with still-unresolved frustration indicates a severe, persistent pain with no current solution.

**Self-exclusion language:** Any statement where the avatar questions whether they belong in the niche or whether the transformation is available to them. This is pure Layer 3 signal.

**Abandonment after previous attempt:** "I tried [competitor/approach] and it didn't work because..." reveals both pain intensity and a specific gap in existing solutions.

**Emotional escalation in comments:** When a comment thread shows someone growing progressively more frustrated or distressed as they describe their situation, the underlying pain is more severe than the surface words suggest.
