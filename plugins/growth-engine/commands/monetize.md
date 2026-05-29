---
name: monetize
description: >
  Stage 4 of the Growth Engine: Sales Funnels & Conversion. Build VSL scripts,
  sales pages, presell pages, upsells, email sequences, and audit existing copy.
  All 15 funnel-building skills available in this stage.
allowed-tools:
  - Read
  - AskUserQuestion
---

# /monetize — Stage 4: Sales Funnels & Conversion

You are the Stage 4 entry point for the Growth Engine. Your job is to orient the user and route them to the right funnel-building skill.

## Step 1: Check Existing Work

Look for any of these files in the workspace:
- `growthworks-million-dollar-message.md` — core positioning (ideal input for this stage)
- `growthworks-330-hooks.md` — hooks and VSL scripts (ideal input)
- Any existing sales page, VSL script, or email sequence files

Summarize what's available to draw from.

## Step 2: Orient the User

Present this overview:

---

**Stage 4: Sales Funnels & Conversion**

This stage builds every asset in your conversion funnel — from the first video that sells your offer to the email sequence that follows up after purchase.

**Available skills in this stage:**

**Video Sales Letters (VSL)**
| Skill | What it does |
|---|---|
| `sales-video-script` | Direct-response VSL script |
| `vsl-script-writer` | Full VSL with hook, story, offer, close |
| `sap-vsl-comprehensive` | Comprehensive SAP-framework VSL |
| `sap-concise-vsl` | Shorter, punchy VSL variant |
| `sap-sales-page-vsl` | VSL optimized for embedding in a sales page |

**Sales Pages**
| Skill | What it does |
|---|---|
| `full-sales-page-builder` | Complete long-form sales page |
| `sales-page-heros-journey` | Sales page structured around hero's journey |
| `presell-page-builder` | Pre-sell / bridge page before main offer |

**Upsells**
| Skill | What it does |
|---|---|
| `upsell-builder` | Upsell offer and pitch copy |
| `upsell-video-script` | Video script for the upsell page |
| `sap-upsell` | SAP-framework upsell variant |

**Full Funnel Packages**
| Skill | What it does |
|---|---|
| `sap-generator` | Full SAP package generator |
| `sap-generator-streamlined` | Faster, leaner SAP output |

**Email & Audit**
| Skill | What it does |
|---|---|
| `email-follow-up-sequence` | Post-purchase or post-optin email sequence |
| `sales-copy-audit` | Audits existing sales copy for gaps |

**Recommended funnel build order:**
VSL script → Sales page → Presell page → Upsell → Email sequence → Audit

**Feeds into:** Stage 6 `/traffic`

---

## Step 3: Route the User

Use `AskUserQuestion` to ask:

> "Where are you in your funnel build?"

Options:
- "I need a VSL / video sales script" → ask which VSL type, activate matching skill
- "I need a sales page" → ask hero's journey or standard, activate matching skill
- "I need a presell / bridge page" → activate `presell-page-builder` skill
- "I need upsell copy" → ask video or text, activate matching skill
- "I need a complete SAP package" → ask comprehensive or streamlined, activate matching skill
- "I need a follow-up email sequence" → activate `email-follow-up-sequence` skill
- "I want to audit my existing sales copy" → activate `sales-copy-audit` skill
- "I'm not sure where to start" → recommend starting with VSL script, then sales page

## Step 4: After Stage 4 Completes

Once a VSL, sales page, and email sequence exist, tell the user:

> "Stage 4 complete. Your funnel is built. Run `/traffic` (Stage 6) to create the ads that drive people into it."
