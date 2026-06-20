# Intake Shortcuts & Partial Data Handling

Reference for handling incomplete brand kits, skipping sections, and resuming sessions.

---

## Completion Status Check

When resuming, query Supabase to assess what's filled:

```sql
SELECT
  brand_name,
  CASE WHEN identity != '{}'::jsonb THEN '✅' ELSE '⬜' END as identity,
  CASE WHEN colors != '{}'::jsonb THEN '✅' ELSE '⬜' END as colors,
  CASE WHEN typography != '{}'::jsonb THEN '✅' ELSE '⬜' END as typography,
  CASE WHEN design_style != '{}'::jsonb THEN '✅' ELSE '⬜' END as design_style,
  CASE WHEN logos != '[]'::jsonb THEN '✅' ELSE '⬜' END as logos,
  CASE WHEN brand_elements != '[]'::jsonb THEN '✅' ELSE '⬜' END as brand_elements,
  CASE WHEN slogans != '[]'::jsonb THEN '✅' ELSE '⬜' END as slogans,
  CASE WHEN channels != '{}'::jsonb THEN '✅' ELSE '⬜' END as channels,
  CASE WHEN jsonb_array_length(avatars) > 0 THEN '✅' ELSE '⬜' END as avatars,
  CASE WHEN jsonb_array_length(influencers) > 0 THEN '✅' ELSE '⬜' END as influencers,
  CASE WHEN jsonb_array_length(competitors) > 0 THEN '✅' ELSE '⬜' END as competitors
FROM brands
WHERE id = '[brand_id]';
```

Present as a checklist to the user.

---

## Section Jump Map

When user says "let's do [section]", jump directly to:

| User says | Jump to SKILL.md Step |
|---|---|
| "identity" / "mission" / "values" | Step 4 |
| "colors" / "palette" | Step 5 |
| "fonts" / "typography" | Step 6 |
| "design" / "style" / "look and feel" | Step 7 |
| "logos" | Step 8 |
| "brand elements" / "patterns" / "shapes" | Step 9 |
| "slogans" / "taglines" | Step 10 |
| "channels" / "social" / "youtube" | Step 11 |
| "avatars" / "audiences" / "personas" | Step 12 |
| "influencers" | Step 13 |
| "competitors" | Step 14 |

---

## Handling "I Don't Know" Answers

If a user doesn't know a value:
- For hex codes: accept color names or descriptions, note as `"primary": "deep navy blue (hex unknown)"`
- For Drive file IDs: leave as `null` and note: "Add file ID when available"
- For dimensions: leave as `0` and note in `purpose` field
- For guidelines: leave as `""` — these are optional

Never block progress on missing optional data. Save partial and move on.

---

## Merging Drive Doc Data with Conversation

When a Drive doc is provided:
1. Extract all data from the doc first
2. Build a partial brand kit object from what was found
3. Show the user: "I found the following from your document: [list]"
4. Ask: "Should I use these, or would you like to update any of them?"
5. Then only ask about sections NOT covered by the document

---

## Quick-Fill Mode

If a user says "just use reasonable defaults" or "fill it in based on what you know":
- Use the company website URL (if provided) to infer design style and colors
- Use the industry to suggest typical color palettes and font styles
- Mark all auto-filled fields with a `"_auto_filled": true` flag in the JSON
- Tell the user what was auto-filled so they can review and correct

---

## Drive Doc Format Accepted

The skill can read any of these formats from Google Drive:
- Google Docs (native)
- PDF brand guides
- Word documents (.docx)
- Plain text files
- PowerPoint / Google Slides (extracts text from slides)

For image-only PDFs (scanned brand guides), note that text extraction may be limited
and offer to proceed conversationally instead.

---

## Saving Frequency

Save to Supabase after each completed section — do not wait until the end.
This ensures no data is lost if the session ends unexpectedly.

After each `UPDATE brands SET [field] = ?::jsonb WHERE id = ?`, confirm to the user:
"[Section name] saved ✅"
