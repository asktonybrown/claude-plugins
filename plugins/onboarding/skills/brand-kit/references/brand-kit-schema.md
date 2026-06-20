# Brand Kit — Full JSONB Schema Reference

Quick reference for all Supabase `brands` table JSONB columns.
Use this when constructing SQL UPDATE statements.

---

## `identity`

```json
{
  "mission": "string",
  "vision": "string",
  "values": ["string"],
  "brand_voice": "string",
  "brand_tone": "string",
  "brand_personality": ["string"],
  "unique_value_proposition": "string",
  "positioning_statement": "string"
}
```

---

## `colors`

```json
{
  "primary": "#hex",
  "secondary": "#hex",
  "accent": "#hex",
  "background": "#hex",
  "text": "#hex",
  "extended_palette": [
    { "name": "string", "hex": "#hex", "usage": "string" }
  ],
  "gradient": "string",
  "dark_mode": {
    "background": "#hex",
    "text": "#hex",
    "primary": "#hex"
  },
  "guidelines": "string"
}
```

---

## `typography`

```json
{
  "primary_font": {
    "name": "string",
    "family": "string",
    "drive_file_id": "string",
    "public_url": "string",
    "weights": ["400", "700"],
    "usage": "headings"
  },
  "secondary_font": { "...same structure..." },
  "body_font": { "...same structure..." },
  "accent_font": { "...same structure..." },
  "scale": {
    "h1": "string",
    "h2": "string",
    "h3": "string",
    "body": "string",
    "caption": "string"
  },
  "line_height": "string",
  "letter_spacing": "string",
  "guidelines": "string"
}
```

---

## `design_style`

```json
{
  "style_label": "string",
  "layout_preference": "string",
  "imagery_style": "string",
  "illustration_style": "string",
  "icon_style": "string",
  "border_radius": "string",
  "shadow_style": "string",
  "animation_style": "string",
  "dark_light_preference": "string",
  "mood_board_drive_folder_id": "string",
  "mood_board_public_url": "string",
  "guidelines": "string"
}
```

---

## `logos` (array)

```json
[
  {
    "name": "string",
    "type": "primary|secondary|icon|wordmark|favicon|watermark",
    "orientation": "horizontal|vertical|square|freeform",
    "purpose": "string",
    "background_compatibility": ["light", "dark", "transparent"],
    "formats": ["svg", "png", "webp"],
    "drive_file_id": "string",
    "public_url": "string",
    "width_px": 0,
    "height_px": 0,
    "size_kb": 0,
    "minimum_size": "string",
    "clear_space": "string",
    "do_not": ["string"]
  }
]
```

---

## `brand_elements` (array)

```json
[
  {
    "name": "string",
    "type": "pattern|texture|shape|divider|badge|stamp|overlay|frame",
    "purpose": "string",
    "drive_file_id": "string",
    "public_url": "string",
    "width_px": 0,
    "height_px": 0,
    "size_kb": 0,
    "usage_context": ["string"]
  }
]
```

---

## `slogans` (array)

```json
[
  {
    "text": "string",
    "purpose": "string",
    "platforms": ["string"],
    "active": true
  }
]
```

---

## `channels`

```json
{
  "website": {
    "url": "string",
    "cms": "string",
    "style_guide_url": "string"
  },
  "youtube": {
    "channel_url": "string",
    "handle": "string",
    "banner_drive_file_id": "string",
    "banner_public_url": "string",
    "profile_photo_drive_file_id": "string",
    "profile_photo_public_url": "string",
    "thumbnail_template_drive_file_id": "string",
    "end_screen_template_drive_file_id": "string"
  },
  "instagram": { "handle": "string", "profile_url": "string" },
  "facebook": { "page_url": "string", "handle": "string" },
  "tiktok": { "handle": "string", "profile_url": "string" },
  "linkedin": { "page_url": "string" },
  "twitter_x": { "handle": "string", "profile_url": "string" },
  "funnels": [
    { "name": "string", "url": "string", "type": "optin|sales|vsl|webinar|event" }
  ],
  "event_pages": [
    { "name": "string", "url": "string", "platform": "string" }
  ]
}
```

---

## `avatars` (array of 3)

```json
[
  {
    "id": "avatar_1",
    "name": "string",
    "age_range": "string",
    "gender": "string",
    "location": "string",
    "income_range": "string",
    "education": "string",
    "occupation": "string",
    "relationship_status": "string",
    "family_situation": "string",
    "day_in_the_life": "string",
    "core_desire": "string",
    "primary_pain_point": "string",
    "secondary_pain_points": ["string"],
    "internal_beliefs": ["string"],
    "external_blame": ["string"],
    "buying_triggers": ["string"],
    "objections": ["string"],
    "language_patterns": ["string"],
    "content_preferences": ["string"],
    "platforms": ["string"],
    "influencers_they_follow": ["string"],
    "offer_sensitivity": "string",
    "price_ceiling": "string",
    "ad_targeting": {
      "interests": ["string"],
      "behaviors": ["string"],
      "demographics": "string",
      "lookalike_source": "string",
      "excluded_audiences": ["string"],
      "keywords": ["string"],
      "placement_preferences": ["string"]
    },
    "photo_drive_file_id": "string",
    "photo_public_url": "string"
  }
]
```

---

## `influencers` (array of 3)

```json
[
  {
    "id": "influencer_1",
    "name": "string",
    "platform": "string",
    "profile_url": "string",
    "niche": "string",
    "why_they_inspire": "string",
    "elements_to_emulate": ["string"],
    "screenshots": [
      {
        "label": "string",
        "drive_file_id": "string",
        "public_url": "string",
        "context": "string",
        "design_json": {
          "primary_colors": ["#hex"],
          "secondary_colors": ["#hex"],
          "font_style": "string",
          "layout_type": "string",
          "dark_or_light": "string",
          "imagery_style": "string",
          "cta_style": "string",
          "mood": "string",
          "spacing": "string",
          "border_radius": "string",
          "shadow_usage": "string",
          "animation_hints": "string",
          "steal_this": "string"
        }
      }
    ]
  }
]
```

---

## `competitors` (array of 3)

```json
[
  {
    "id": "competitor_1",
    "name": "string",
    "website_url": "string",
    "platform": "string",
    "profile_url": "string",
    "niche": "string",
    "price_point": "string",
    "core_promise": "string",
    "what_they_do_well": ["string"],
    "gaps_and_weaknesses": ["string"],
    "audience_size_signal": "string",
    "positioning_angle": "string",
    "screenshots": [
      {
        "label": "string",
        "drive_file_id": "string",
        "public_url": "string",
        "context": "string",
        "design_json": { "...same as influencer design_json..." }
      }
    ]
  }
]
```
