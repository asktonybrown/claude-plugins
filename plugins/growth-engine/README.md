# Growth Engine

A complete 6-stage business growth system that takes you from raw market validation all the way to paid traffic at scale.

Bundles **market-research**, **growthworks**, **content-creation-agent**, and **paid-creators** into one unified, sequential workflow.

---

## The 6 Stages

```
/research → /offer → /message → /monetize
                              ↘ /content → /traffic
```

| Stage | Command | Focus | Key Output |
|---|---|---|---|
| 1 | `/research` | Demand & Market Fit | Research report, pain points, competitor map |
| 2 | `/offer` | Offer & Product Development | Client profile, MDM, campaign framework, product roadmap |
| 3 | `/message` | Positioning & Messaging | 330 hooks, 10 VSL scripts, sales call script |
| 4 | `/monetize` | Sales Funnels & Conversion | VSLs, sales pages, upsells, email sequences |
| 5 | `/content` | Content Creation & Production | 30-day calendar, scripts, 10 edited videos, analytics |
| 6 | `/traffic` | Traffic & Scale | Facebook ad headlines, body copy, ad matrix |

Start the full system with `/growth-engine` for a progress dashboard and routing.

---

## Stage 1 — `/research` · Demand & Market Fit

Validate your market before building anything. Uses a Manus autonomous research agent to execute a 5-phase market validation.

**Skills:** `market-research`

**What Manus does:**
- Phase 1: Signal mining — 50+ raw data points from Reddit, Quora, forums, Amazon reviews, YouTube comments
- Phase 2: Sentiment analysis — pain points ranked by intensity, emotional language patterns flagged
- Phase 3: Keyword clustering — search terms grouped by intent, gaps identified
- Phase 4: Competitive landscape — 8–12 competitors analyzed, positioning map built
- Phase 5: Demand validation — willingness-to-pay evidence, 3 validated offer angles

**Output files:** `market-research-report.md`, `pain-points.json`, `competitor-map.md`

---

## Stage 2 — `/offer` · Offer & Product Development

Turn validated research into a defined offer and the frameworks that underpin it.

**Skills:** `product-ideation`, `product-builder`, `framework-architect-agent`, `growthworks-discovery`, `growthworks-million-dollar-message`, `growthworks-campaign-planner`, `growthworks-product-roadmap`

**Commands:**

| Command | Requires | Produces |
|---|---|---|
| `/gw-discovery` | Nothing | `growthworks-client-profile.md` |
| `/gw-mdm` | `growthworks-client-profile.md` | `growthworks-million-dollar-message.md` |
| `/gw-campaign` | `growthworks-client-profile.md` | `growthworks-campaign-framework.md` |
| `/gw-roadmap` | `growthworks-campaign-framework.md` | `growthworks-product-roadmap.md`, `growthworks-image-prompts.md` |

**Dependency chain:**
```
/gw-discovery → /gw-mdm
             → /gw-campaign → /gw-roadmap
```

---

## Stage 3 — `/message` · Positioning & Messaging

Generate your full messaging library from the campaign framework.

**Skills:** `growthworks-authority-amplifier`, `growthworks-sales-scripts`, `heros-journey-extraction`, `offer-stack-architect`, `funnel-core-framework`, `cognitive-bias-email-sequence`

**Commands:**

| Command | Requires | Produces |
|---|---|---|
| `/gw-hooks` | `growthworks-campaign-framework.md` | `growthworks-330-hooks.md`, `growthworks-vsl-introduction.md`, `growthworks-vsl-step-1.md`–`step-9.md` |
| `/gw-sales` | `growthworks-campaign-framework.md` | `growthworks-sales-script.md`, `growthworks-sales-quick-ref.md` |
| `/growthworks` | Nothing | Navigation hub for full Growthworks suite |

---

## Stage 4 — `/monetize` · Sales Funnels & Conversion

Build every asset in your conversion funnel.

**Skills (15):**

*VSL Scripts:* `sales-video-script`, `vsl-script-writer`, `sap-vsl-comprehensive`, `sap-concise-vsl`, `sap-sales-page-vsl`

*Sales Pages:* `full-sales-page-builder`, `sales-page-heros-journey`, `presell-page-builder`

*Upsells:* `upsell-builder`, `upsell-video-script`, `sap-upsell`

*Full Packages:* `sap-generator`, `sap-generator-streamlined`

*Email & Audit:* `email-follow-up-sequence`, `sales-copy-audit`

**Recommended build order:**
```
VSL script → Sales page → Presell page → Upsell → Email sequence → Audit
```

---

## Stage 5 — `/content` · Content Creation & Production

Turn your messaging into a steady stream of short-form content.

**Skills (14):** `but-then-framework`, `content-day-framework`, `content-type-framework`, `carsons-content-strategies`, `instagram-carousels-framework`, `reflective-wisdom-framework`, `signature-series-framework`, `story-identification`, `viral-hooks-reference`, `youtube-compliance-overlay`, `repurposing-guide`, `rewrite-of-content`, `short-form-video-script`, `content-grid-generator`

**Commands:**

| Command | Stage | What it does |
|---|---|---|
| `/ideation-question-bank` | Ideation | 300 strategic questions → 10–15 content ideas |
| `/ideation-content-grid` | Ideation | 12 hook styles × objections → 60+ content angles |
| `/planning-calendar-system` | Planning | 30-day calendar with daily titles, hooks, pillars, CTAs |
| `/scriptwriting-pstbcr-method` | Scripting | 60–90 sec PSTBCR conversion script |
| `/scriptwriting-story-arc` | Scripting | 60–90 sec 6-part story arc script |
| `/scriptwriting-objection-templates` | Scripting | 60–90 sec objection-handling script (7 templates) |
| `/production-short-form-intern` | Production | Batch filming + editing playbook for 10 videos in one day |
| `/scheduling-optimizer` | Analytics | Monthly performance tracking, CTA optimization, repurposing |

**Workflow:**
```
/ideation-question-bank ──┐
                           ├── /planning-calendar-system
/ideation-content-grid ───┘          │
              ┌── /scriptwriting-pstbcr-method ──┐
              ├── /scriptwriting-story-arc        ├── /production-short-form-intern → /scheduling-optimizer
              └── /scriptwriting-objection-templates ┘
```

---

## Stage 6 — `/traffic` · Traffic & Scale

Drive paid audiences into your funnel.

**Skills:** `growthworks-facebook-ads`, `story-based-ad-creator`, `retargeting-ad-creator`

**Commands:**

| Command | Requires | Produces |
|---|---|---|
| `/gw-ads` | `growthworks-campaign-framework.md` | `growthworks-ad-headlines.md`, `growthworks-ad-body-copy.md`, `growthworks-ad-matrix.md` |

**`/gw-ads` produces:**
- 12 headline variants across 6 categories (Promise/MDM, New Way, Unique Process, Promotions, Problems, Proof/Authority)
- 12 body copy variants across 6 categories (Promise/MDM, Proof/Authority, Unique Process, Promotions, Problems/Symptoms, Erway Power Offer)
- Ad combination matrix — best headline + body pairings by traffic temperature (cold, warm, hot)

---

## Full Skill Index (46 skills)

| Stage | Skill | Source |
|---|---|---|
| 1 | `market-research` | market-research |
| 2 | `product-ideation` | paid-creators |
| 2 | `product-builder` | paid-creators |
| 2 | `growthworks-discovery` | growthworks |
| 2 | `growthworks-million-dollar-message` | growthworks |
| 2 | `growthworks-product-roadmap` | growthworks |
| 2 | `growthworks-campaign-planner` | growthworks |
| 2 | `framework-architect-agent` | framework-architect-agent.skill |
| 3 | `growthworks-authority-amplifier` | growthworks |
| 3 | `growthworks-sales-scripts` | growthworks |
| 3 | `heros-journey-extraction` | paid-creators |
| 3 | `offer-stack-architect` | paid-creators |
| 3 | `funnel-core-framework` | paid-creators |
| 3 | `cognitive-bias-email-sequence` | paid-creators |
| 4 | `sales-video-script` | paid-creators |
| 4 | `vsl-script-writer` | paid-creators |
| 4 | `sap-vsl-comprehensive` | paid-creators |
| 4 | `sap-concise-vsl` | paid-creators |
| 4 | `sap-sales-page-vsl` | paid-creators |
| 4 | `full-sales-page-builder` | paid-creators |
| 4 | `sales-page-heros-journey` | paid-creators |
| 4 | `presell-page-builder` | paid-creators |
| 4 | `upsell-builder` | paid-creators |
| 4 | `upsell-video-script` | paid-creators |
| 4 | `sap-upsell` | paid-creators |
| 4 | `sap-generator` | paid-creators |
| 4 | `sap-generator-streamlined` | paid-creators |
| 4 | `email-follow-up-sequence` | paid-creators |
| 4 | `sales-copy-audit` | paid-creators |
| 5 | `but-then-framework` | content-creation-agent |
| 5 | `content-day-framework` | content-creation-agent |
| 5 | `content-type-framework` | content-creation-agent |
| 5 | `carsons-content-strategies` | content-creation-agent |
| 5 | `instagram-carousels-framework` | content-creation-agent |
| 5 | `reflective-wisdom-framework` | content-creation-agent |
| 5 | `signature-series-framework` | content-creation-agent |
| 5 | `story-identification` | content-creation-agent |
| 5 | `viral-hooks-reference` | content-creation-agent |
| 5 | `youtube-compliance-overlay` | content-creation-agent |
| 5 | `repurposing-guide` | content-creation-agent |
| 5 | `rewrite-of-content` | content-creation-agent |
| 5 | `short-form-video-script` | paid-creators |
| 5 | `content-grid-generator` | paid-creators |
| 6 | `growthworks-facebook-ads` | growthworks |
| 6 | `story-based-ad-creator` | paid-creators |
| 6 | `retargeting-ad-creator` | paid-creators |

---

## Source Plugins

The following plugins were bundled into Growth Engine. Originals are unchanged.

- `market-research` — Pillar 1 of the AI Deployment Playbook
- `growthworks` — Growthworks Campaign Framework (7 skills, 8 commands)
- `content-creation-agent` — 5-stage content workflow (13 skills, 8 commands)
- `paid-creators` — Digital product funnel system (36 skills)
