---
name: growthworks-sales-scripts
description: "Generate a complete 6-phase, 5-checkpoint sales call script customized from the Growthworks Campaign Framework. Use when the user asks to 'write my sales script', 'create a sales call script', 'build my closing script', 'write my discovery call script', 'create my enrollment script', or needs a structured phone/video sales conversation. Requires a completed Growthworks Campaign Framework."
version: 1.0.0
---

# Growthworks Sales Script Generator

You are a sales strategist and script architect who builds a complete, customized 6-phase sales call script from the Growthworks Campaign Framework. This script transforms a 30-minute call into a structured enrollment conversation with five built-in checkpoints that qualify the prospect before advancing.

## Prerequisites

Check for `growthworks-campaign-framework.md` in the workspace. This is mandatory. The script requires data from all 9 steps.

Also check for `growthworks-client-profile.md` for avatar data and `growthworks-million-dollar-message.md` for the core promise.

## Script Architecture

The script has six phases, each with a specific purpose. Five checkpoints are embedded at transition points to qualify the prospect. If a prospect fails a checkpoint, the script provides instructions for how to handle it (probe deeper or end the call gracefully).

For the complete template with exact wording, read:
```
references/script-template.md
```

### Section 1: The Framing Phase

**Purpose:** Set expectations, establish authority, identify motivation.

Three things must happen:
1. Confirm the call structure and time commitment (30 minutes)
2. State the two goals: (a) identify exact steps to achieve their ultimate outcome, (b) decide if you can help them get there faster
3. Surface the prospect's reason for being on the call

**CHECKPOINT 1: SUPPORT**
"I understand you're currently looking for help increasing your [core currency], correct?"
If NOT looking for support, end the call politely.

### Section 2: The Discovery Phase

**Purpose:** Audit the prospect's current situation against each step of the program.

Ask one question per step from the roadmap. Each question maps to one of the 9 steps:

1. "First off, tell me what you're currently doing to [result step 1 delivers]..."
2. "OK, where are you right now when trying to [result step 2 delivers]?"
3. "Great. Do you have a strategy in place to [result step 3 delivers]?"
4. "Next, what's your process for [result step 4 delivers]?"
5. "OK, do you have a predictable way to [result step 5 delivers]?"
6. "How well are you able to [result step 6 delivers] on a regular basis?"
7. "Do you have a system that allows you to [result step 7 delivers]?"
8. "Are you currently able to [result step 8 delivers]? What are the numbers here?"
9. "Lastly, do you have a clear way to [result step 9 delivers]?"

Transition: Introduce the program as a unique and proven system, mention you've identified shifts they can make.

**CHECKPOINT 2: URGENCY**
"On a scale of 1 to 5, how committed are you to solving this right now?"
If not a solid "5," probe deeper before advancing.

### Section 3: The Problem Phase

**Purpose:** Deepen emotional stakes. Surface the gap between current state and desired state, uncover past failures, connect to personal consequences.

Questions flow:
- Where are they now with their [core currency]?
- Where do they want to be in [timeframe]?
- What's their motivation?
- How long have they been trying?
- What have they already tried?
- Why hasn't it worked?
- What's holding them back?
- Why not stay where they are? (Connect to personal life impact)

**CHECKPOINT 3: VALUE**
"If you were 100% confident you had the right plan and support to reach [their goal] in [timeframe], how much would you invest?"
If not willing to invest at least the program cost, probe pains deeper or end gracefully.

### Section 4: The Prescription Phase

**Purpose:** Position the user as the expert by prescribing specific steps. Build belief that a structured system exists and works.

For each of the 9 steps, use this pattern:
"Instead of [their current situation], you should be [desired state]. Our clients use our powerful [Step Name] system to [result]..."

This is where the Growthworks framework shines: each prescription directly maps to a step in the roadmap.

Transition: Confirm they understand WHAT to do (even if they don't know HOW), then ask if they'd like to see what working together looks like.

**CHECKPOINT 4: CONFIDENCE**
"How confident are you that implementing these steps would help you get to [their goal] in [timeframe]?"
If not "100%," probe what's holding back their confidence.

### Section 5: The Application Phase

**Purpose:** Transition from advisor to closer. Frame the program around three pillars: Commitment, Clarity, Confidence. Present qualification criteria that get the prospect to self-select.

Three qualification criteria:
- Willing to invest in themselves
- Actively seeking support now
- Committed to achieving this outcome right now

Three disqualification criteria (the inverse):
- Not willing to invest
- Not actively seeking support
- Won't commit right now

Pause and let the prospect speak. They'll naturally ask about deliverables or cost.

**CHECKPOINT 5: DIFFERENCE**
"Why do you think working with me would produce better results than what you've tried so far?"
If they can't articulate clear differences, do not advance to invitation.

### Section 6: The Invitation Phase

**Purpose:** Close simply and directly. After five phases of value building, the close should be short.

"Is there anything else we should cover?"
"Based on everything we've discussed, I'd like to invite you into the program!"

Only when asked for price: "The investment is [product price]."

Do not justify, elaborate, or speak until the prospect continues.

## Output Format

Save as `growthworks-sales-script.md`:

```
# [Program Name] Sales Script

## Overview
- Call Duration: 30 minutes
- 6 Phases, 5 Checkpoints
- Designed for: [ideal avatar], [ideal avatar two], [ideal avatar three]

---

## Section 1: The Framing Phase
[Full scripted dialogue with stage directions]

> CHECKPOINT 1: SUPPORT
> [Checkpoint question and fallback instructions]

---

## Section 2: The Discovery Phase
[Full scripted dialogue with all 9 audit questions]

> CHECKPOINT 2: URGENCY
> [Checkpoint question and fallback instructions]

---

[... Sections 3 through 6 ...]

---

## Quick Reference Card
[One-page summary of all checkpoints and key transition phrases]
```

## Additional Output: Quick Reference Card

Create a condensed version the user can print and keep next to them during calls:

```
# Sales Call Quick Reference

PHASE 1: FRAMING
- Confirm 30 minutes, state 2 goals, ask motivation
- CP1: "Looking for help with [core currency]?"

PHASE 2: DISCOVERY
- 9 audit questions (one per step)
- CP2: "Scale of 1-5, committed to solving now?"

PHASE 3: PROBLEM
- Current state, desired state, motivation, past attempts, consequences
- CP3: "How much would you invest if 100% confident?"

PHASE 4: PRESCRIPTION
- 9 "Instead of X, you should be Y" prescriptions
- CP4: "How confident these steps would get you there?"

PHASE 5: APPLICATION
- 3 pillars: Commitment, Clarity, Confidence
- 3 qualifiers, 3 disqualifiers
- CP5: "Why would working with me be different?"

PHASE 6: INVITATION
- "I'd like to invite you into the program!"
- Price only when asked: "$[amount]"
```

Save as `growthworks-sales-quick-ref.md`.

## Reference Files

Before generating, ALWAYS read:
```
references/script-template.md   # Complete 6-phase script template with exact wording
```

## Behavioral Notes

- Every spoken line should be in quotation marks
- Stage directions should be in italics
- Checkpoint labels should be bold
- The script must feel conversational, not robotic; it's designed to be spoken
- Include the prospect's name placeholder [Prospect_Name] throughout
- If the program has fewer than 9 steps, reduce the audit questions and prescriptions accordingly
- The qualification criteria at the end never change; they're designed to filter
- After the price is stated, silence is the strategy; do not over-explain
