---
description: Create your product roadmap and image prompts
allowed-tools: Read, Write, Edit, TodoWrite
---

Run the growthworks-product-roadmap skill.

First check for `growthworks-campaign-framework.md` in the workspace. If it does not exist, tell the user to run /gw-campaign first.

Part 1: Create the Product Roadmap document from the campaign framework data. For each of the 9 steps, document: step name, core currency, general topic, result, 3 struggles, 3 questions, 3 actions, and step-level Million Dollar Message.

Part 2: Generate AI image prompts for:
- 1 Overview Roadmap image (3-column layout, all stages and steps)
- Up to 9 Step Detail Page images (structured grid with sections for results, struggles, and actions)

Use phase-coded colors: Stage 1 green, Stage 2 amber, Stage 3 blue. All icons are line-art/outline style.

Read `${CLAUDE_PLUGIN_ROOT}/skills/growthworks-product-roadmap/references/framework-spec.md` for layout specifications.

Save as `growthworks-product-roadmap.md` and `growthworks-image-prompts.md` in the workspace folder.
