# Design JSON Schema & Vision Extraction Prompt

Used when analyzing influencer and competitor screenshots uploaded to Google Drive.

---

## Vision Extraction Prompt

When you have access to a screenshot image, analyze it using the following prompt:

```
Analyze this screenshot and extract the following design properties. Be specific —
use exact hex codes where visible, exact descriptions where not. If a value is
unclear or not present, write "unknown" rather than guessing.

Return a JSON object with these exact fields:

{
  "primary_colors": ["#hex", "#hex"],        // dominant colors used most prominently
  "secondary_colors": ["#hex", "#hex"],      // supporting colors (backgrounds, borders, etc.)
  "font_style": "string",                    // describe the font: serif/sans-serif, weight, style
                                             // e.g. "bold sans-serif headlines, light body text"
  "layout_type": "string",                   // describe the layout structure
                                             // e.g. "hero left text / image right", "centered hero",
                                             // "card grid", "full-bleed banner", "split screen"
  "dark_or_light": "dark|light|mixed",       // overall background theme
  "imagery_style": "string",                 // describe the imagery
                                             // e.g. "real people candid", "product flat-lay",
                                             // "illustrated characters", "abstract shapes", "none"
  "cta_style": "string",                     // describe call-to-action buttons/links
                                             // e.g. "high-contrast pill button in accent color",
                                             // "underlined text link", "ghost button outline"
  "mood": "string",                          // overall emotional feel
                                             // e.g. "energetic and bold", "calm and trustworthy",
                                             // "premium and exclusive", "friendly and approachable"
  "spacing": "string",                       // describe whitespace usage
                                             // e.g. "generous whitespace", "dense/compact",
                                             // "moderate padding", "edge-to-edge content"
  "border_radius": "string",                 // describe rounded corners
                                             // e.g. "sharp (0px)", "slightly rounded (4-8px)",
                                             // "very rounded (16px+)", "pill-shaped buttons"
  "shadow_usage": "string",                  // describe shadows and depth
                                             // e.g. "no shadows", "subtle card shadows",
                                             // "prominent drop shadows", "inner shadows"
  "animation_hints": "string",               // any visible animation or motion indicators
                                             // e.g. "none visible", "hover states likely",
                                             // "scroll animations suggested", "video background"
  "steal_this": "string"                     // plain English: what is the single most powerful
                                             // design choice here that we should replicate?
                                             // 1-3 sentences max. Be specific and actionable.
}
```

---

## Field Definitions

| Field | What to Look For |
|---|---|
| `primary_colors` | The 1-3 colors that appear most prominently — in hero sections, headlines, CTAs |
| `secondary_colors` | Supporting colors — backgrounds, borders, secondary text, icon fills |
| `font_style` | Weight (bold/light), style (serif/sans/script), contrast between heading and body |
| `layout_type` | The structural pattern — how content blocks are arranged on the page |
| `dark_or_light` | Is the overall background dark, light, or does it switch? |
| `imagery_style` | What kind of images/graphics are used and how they're treated |
| `cta_style` | Button shape, color, size, and placement patterns |
| `mood` | The emotional experience the design creates |
| `spacing` | How much breathing room exists between elements |
| `border_radius` | How corners are treated across cards, buttons, and containers |
| `shadow_usage` | Depth cues — flat design vs. layered/elevated elements |
| `animation_hints` | Visual cues that suggest motion even in a static screenshot |
| `steal_this` | The one thing worth directly replicating for this brand |

---

## Color Extraction Tips

- Look for the most saturated color — that's usually the primary brand color
- The background of the hero section is often the brand's "background" color
- CTA buttons almost always use the accent or primary color
- Text is usually a very dark shade (#111, #1a1a1a, #2d2d2d) not pure black (#000)
- If you can see a gradient, describe it: "linear gradient from [color] to [color]"

---

## Example Output

```json
{
  "primary_colors": ["#E8441A", "#1A1A2E"],
  "secondary_colors": ["#F5F5F0", "#FFFFFF"],
  "font_style": "bold geometric sans-serif headlines (likely Montserrat or similar), light body text — high contrast between heading and body weight",
  "layout_type": "full-bleed dark hero with centered text, three-column feature cards below",
  "dark_or_light": "mixed — dark hero section, light content sections below",
  "imagery_style": "real people in professional settings, slightly desaturated with warm overlay",
  "cta_style": "high-contrast orange pill button (#E8441A), white text, prominent above the fold",
  "mood": "energetic and ambitious — designed to make the visitor feel urgency and possibility",
  "spacing": "generous whitespace in content sections, tighter spacing in hero for impact",
  "border_radius": "pill-shaped primary CTA buttons, slightly rounded (8px) on cards",
  "shadow_usage": "subtle card shadows with 8px blur, no shadows on hero elements",
  "animation_hints": "hover states likely on cards and CTA, possible parallax on hero background",
  "steal_this": "The high-contrast orange CTA on dark background creates immediate visual hierarchy that pulls the eye. Use this exact contrast pattern — dark background + single saturated accent color for the primary action — across all above-the-fold sections."
}
```
