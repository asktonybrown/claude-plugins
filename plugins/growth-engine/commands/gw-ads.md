---
description: Generate Facebook ad headlines and body copy
allowed-tools: Read, Write, Edit, TodoWrite
---

Run the growthworks-facebook-ads skill.

First check for `growthworks-campaign-framework.md` in the workspace. If it does not exist, tell the user to run /gw-campaign first.

Part 1: Generate 12 ad headline variants across 6 categories (Promise/MDM, New Way, Unique Process, Promotions, Problems, Proof/Authority).

Read `${CLAUDE_PLUGIN_ROOT}/skills/growthworks-facebook-ads/references/headline-templates.md` for templates. Save as `growthworks-ad-headlines.md`.

Part 2: Generate 12 body copy variants across 6 categories (Promise/MDM, Proof/Authority, Unique Process, Promotions, Problems/Symptoms, Erway Power Offer).

Read `${CLAUDE_PLUGIN_ROOT}/skills/growthworks-facebook-ads/references/body-templates.md` for templates. Save as `growthworks-ad-body-copy.md`.

Part 3: Create an ad combination matrix showing best pairings by traffic temperature (cold, warm, hot).

Save as `growthworks-ad-matrix.md`.

Replace all placeholders with actual data. Keep the [LINK] placeholder as-is for the user to add their URL.
