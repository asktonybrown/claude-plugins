---
description: Generate 330 hooks/headlines and VSL scripts
allowed-tools: Read, Write, Edit, TodoWrite
---

Run the growthworks-authority-amplifier skill.

First check for `growthworks-campaign-framework.md` in the workspace. If it does not exist, tell the user to run /gw-campaign first.

Part 1: Generate 330 hooks across 31 categories (33 hooks per section, 10 sections: 9 steps + entire roadmap).

Read `${CLAUDE_PLUGIN_ROOT}/skills/growthworks-authority-amplifier/references/hook-templates.md` for all 31 category templates. Replace every placeholder with actual data from the campaign framework. No brackets should remain.

Save as `growthworks-330-hooks.md`.

Part 2: Generate VSL scripts.

Read `${CLAUDE_PLUGIN_ROOT}/skills/growthworks-authority-amplifier/references/introduction-template.md` for the Program Introduction VSL template. Save as `growthworks-vsl-introduction.md`.

Read `${CLAUDE_PLUGIN_ROOT}/skills/growthworks-authority-amplifier/references/step-cheatsheet-template.md` for the Step Cheat Sheet template. Generate one script per step. Save as `growthworks-vsl-step-1.md` through `growthworks-vsl-step-9.md`.

Work in order: hooks first, then introduction VSL, then step VSLs one at a time. After each file, tell the user it's saved and ask if they want to continue.
