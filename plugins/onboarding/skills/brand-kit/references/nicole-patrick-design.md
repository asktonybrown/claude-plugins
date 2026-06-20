# design.md — Nicole Patrick / Rep The Movement

## Brand Identity

**Brand:** Nicole Patrick Fashion Apparel
**Sub-brand / Campaign:** Rep The Movement — Limited Edition
**Aesthetic:** Luxury streetwear meets motivational movement. Bold, unapologetic, aspirational.
**Tone:** Empowering, exclusive, direct. "Made for what you train for."

---

## Color System

| Token | Name | Hex | Usage |
|---|---|---|---|
| `--color-black` | Deep Black | `#0A0A0A` | Primary background |
| `--color-gold-light` | Gold Highlight | `#F5D97A` | Headline accents, logo, borders |
| `--color-gold-mid` | Gold Base | `#C9A227` | Body gold text, labels |
| `--color-gold-dark` | Gold Shadow | `#8B6914` | Gold depth, foil shadow |
| `--color-white` | Pure White | `#FFFFFF` | Primary display type, shirt graphics |
| `--color-red-accent` | Burnt Orange | `#C0390B` | Accent letterforms ("ENT", highlights) |
| `--color-warm-bg` | Warm Bokeh | `#1A1208` | Subtle warm tone for backgrounds |
| `--color-border-gold` | Border Gold | `#D4A843` | UI borders, button outlines |

### Gold Gradient (foil effect)
```
linear-gradient(180deg, #F5D97A 0%, #C9A227 40%, #8B6914 70%, #C9A227 100%)
```

---

## Typography

### Typeface Roles

| Role | Style | Weight | Case | Usage |
|---|---|---|---|---|
| Display Hero | Condensed Bold / Ultra | 900 | ALL CAPS | "REP THE MOVEMENT" headline |
| Brand Name | Wide-tracked Serif or Sans | 400–600 | ALL CAPS | "NICOLE PATRICK" |
| Subhead | Condensed Medium | 600 | ALL CAPS | "LIMITED EDITION", labels |
| Body / CTA | Bold Sans | 700 | ALL CAPS | Button labels, tags |
| Shirt Graphic | Distressed Bold Block | 900 | ALL CAPS | On-garment typography |

### Type Scale

| Level | Size (px) | Line Height | Letter Spacing |
|---|---|---|---|
| Hero | 96–120 | 0.9 | -0.02em |
| Brand Name | 28–36 | 1.1 | 0.25em |
| Subhead | 16–20 | 1.2 | 0.15em |
| Label / CTA | 14–16 | 1.4 | 0.1em |

### Texture Treatment
- Primary display type uses **distressed / grunge texture overlay** — white base with noise/grain mask
- Gold type uses **foil gradient** (see color system above) applied as gradient fill
- Accent type ("ENT") uses flat `--color-red-accent` with slight roughness

---

## Logo Mark

**Element:** Gold filigree ornamental heart
**Style:** Maori / Celtic-inspired interlace pattern
**Color:** `--color-gold-light` to `--color-gold-mid` gradient
**Placement:** Centered above brand name, adequate clear space equal to mark height on all sides
**Minimum size:** 40px wide
**Usage:** Never recolor. Never place on light backgrounds without dark background container.

---

## Layout System

### Banner / Hero (16:9 or 2:1 landscape)
```
┌─────────────────────────────────────────────────────────┐
│  [DARK BG + warm bokeh]                                 │
│                                                         │
│         [LOGO MARK — centered]                          │
│         NICOLE PATRICK  ← wide-tracked brand name      │
│                                                         │
│   REP THE          │                                    │
│   MOVEMENT         │    [MODEL PHOTO — right aligned]   │
│                    │                                    │
│   LIMITED EDITION  │                                    │
│   [FASHION APPAREL CTA BOX]                             │
└─────────────────────────────────────────────────────────┘
```

**Left zone:** 55–60% width — all text elements, vertically centered
**Right zone:** 40–45% width — model photography, edge-to-frame, no crop on face

### Spacing
| Token | Value | Usage |
|---|---|---|
| `--space-xs` | 4px | Icon gaps |
| `--space-sm` | 8px | Label padding |
| `--space-md` | 16px | Section gaps |
| `--space-lg` | 32px | Major section separation |
| `--space-xl` | 64px | Hero padding |

---

## UI Components

### CTA Badge / Label Box
```
[🏷 FASHION APPAREL]
```
- Background: transparent
- Border: 2px solid `--color-border-gold`
- Text: `--color-white`, bold, ALL CAPS, letter-spacing 0.1em
- Icon: gold t-shirt glyph, left of text
- Padding: 8px 20px
- Border radius: 2px (sharp, not rounded)

### Scarcity Label
```
LIMITED EDITION - WHILE SUPPLIES LAST
```
- Text: `--color-gold-mid`, spaced caps
- No background or border
- Placed directly above CTA badge

### Ornamental Divider
- Thin horizontal rule in `--color-gold-mid` at 30–40% opacity
- Used sparingly between label tiers

---

## Photography Direction

- **Subject:** Female model, confident neutral expression, direct gaze
- **Wardrobe:** Brand apparel front-and-center — tee must be fully legible
- **Background:** Warm dark blur (bokeh), amber/golden tone, depth of field
- **Lighting:** Dramatic split or Rembrandt — warm key light from upper left
- **Composition:** Model enters frame from right edge, cropped mid-thigh or above
- **Color grading:** Warm shadows, rich blacks, no cool tones

---

## Motion / Animation Guidelines

- **Entrance:** Text layers slide up with stagger (100ms between layers)
- **Gold shimmer:** Subtle gradient sweep across gold text, loop every 4–6s
- **Accent pulse:** "ENT" red accent — 1px glow pulse, subtle, 2s loop
- **Model reveal:** Fade in from right, slight Ken Burns zoom-out
- **CTA badge:** Border shimmer on hover (gradient sweep)

---

## Do / Don't

| ✅ Do | ❌ Don't |
|---|---|
| Use deep black as the only background | Use white or light backgrounds |
| Apply gold gradient to display headlines | Use flat yellow as a gold substitute |
| Use ALL CAPS for all typography | Mix sentence case with caps |
| Keep model photo dark and warm | Use bright, clinical photography |
| Use distressed texture on hero type | Use clean, unmodified fonts for hero |
| Maintain gold border on CTA elements | Use plain text CTAs without framing |
| Pair red accent sparingly (1 word/element max) | Use red accent on more than 15% of text |

---

## File Naming Convention

```
nicole-patrick-[campaign]-[format]-[variant].[ext]

Examples:
  nicole-patrick-rep-the-movement-banner-v1.png
  nicole-patrick-rep-the-movement-social-square-v2.jpg
  nicole-patrick-rtm-tshirt-graphic-white.svg
```

---

## Asset Checklist Per Campaign

- [ ] Hero banner (1920×1080)
- [ ] Social square (1080×1080)
- [ ] Social story (1080×1920)
- [ ] Email header (600×200)
- [ ] T-shirt graphic (SVG, white on transparent)
- [ ] Logo mark (SVG, gold gradient)
- [ ] Logo mark (PNG, white — for dark embroidery)
