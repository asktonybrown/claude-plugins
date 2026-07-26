# Phase 3: Add comms sources

**Goal:** Activate the `brief-source-comms` helper so the brief carries a team comms section built from the Q4 rules, across whichever platforms the client actually uses.

**Time:** about 15 minutes.

**Why it exists:** Team messaging is the highest-signal and highest-noise source in the whole brief. The Q4 rules from Phase 1 are the only thing standing between a useful five-line section and a wall of chatter nobody reads.

---

## What to say

> "Phase 3 adds team comms. The `brief-source-comms` helper ships with askOS and is already in your plugin folder. The brief calls it whenever Q4 has rules in it.
>
> It is platform-agnostic: Slack, Discord, Telegram, Teams, whatever you use. First we work out which connectors you actually have live, then we check your Q4 rules match those platforms, then we run the brief and tune what comes out."

---

## Step 1: name the platforms

> "Which messaging platforms run your work life? Slack, Discord, Telegram, Teams, anything else?"

Cross-reference the answer against Q4 in `projects/daily-brief/brief-preferences.md`:

| Situation | Do this |
|---|---|
| Uses a platform, no Q4 section for it | Go back to the Phase 1 Q4 script and write that section now |
| Q4 section exists for a platform they do not use | Remove it. Pulling from a dead platform is pure cost. |
| Q4 matches reality | Continue |

---

## Step 2: verify the connectors, per platform

> "Open your connector settings and check each platform you use. Tell me which show as connected and which do not."

**Connected:** confirm the permissions are read-only. The exact permission names differ by platform but the principle does not: the helper must be able to list channels, read messages, and look up users, and nothing else. If the connector exposes send, post, write, modify, or react as separate toggles, every one of them stays off.

**Not connected:** walk them through connecting it, and as the permission list appears on the authorization screen, have them confirm only the read scopes are enabled. After connecting, confirm the connector shows green.

**Cannot connect,** because a workspace admin has to approve it or no connector exists for that platform yet: pause that platform. Three options, and it is their choice:

- Continue with the platforms that are connected
- Come back later by re-running `/onboard-daily-brief`, which resumes at this phase
- Drop the platform from Q4 if they are not going to use it

Do not stall the whole install on one platform.

---

## Step 3: confirm the helper is on disk

Confirm `skills/brief-source-comms/SKILL.md` exists in the plugin install. Phase 0 already checked this; check again, because a plugin can be reinstalled between sessions and this phase is the one that breaks when it is missing.

If it is gone, the install is partial. Reinstall askOS and return here.

---

## Step 4: run the brief

Have the client run `morning-brief`.

The brief should now carry a single unified team comms section between urgent inbox and quick wins. Items from every connected platform appear in one list, each tagged with its source:

```
## Team comms
- **[Slack #acme-team]** Mike flagged scope creep on the landing page revisions, 9:42 PM yesterday
- **[Slack #urgent]** Mention from Jenny: "can we move the 10 AM?", 7:03 AM today
- **[Slack DM Lisa]** "approved the welcome sequence, looks great"
- **[Discord #cohort]** Student question about connector setup, Marco, 6:14 AM today
- _3 other DMs unread (filtered)_
```

One platform or five, the tags stay. A client who adds a second platform in six months should see no structural change to their brief.

Per Pattern B in `lib/dispatch.md`, if the helper is unavailable or errors, the brief emits its stated degraded line rather than an empty heading. An empty heading reads as "you had no messages", which is a different and much worse fact than "I could not look".

---

## Step 5: diagnose the section

Ask, per platform:

1. Are these real unread messages from the last 24 hours?
2. Is anything showing from a channel that is not on the Q4 list?
3. Was anything filtered that they would actually have wanted to see?
4. Are bot messages leaking through?
5. Can they read the whole section in five seconds?

**More than eight items total:** the filters are too broad somewhere. Find which platform dominates the list and tighten that one first, not all of them at once.

**Items missing for a platform:** the channel or server name in Q4 is probably misspelled. These are usually case-sensitive. Have the client copy the exact name from the platform's own interface and paste it in.

**Bots leaking:** add the specific bot names to that platform's filter list.

**A platform pulling nothing at all:** the connector token has probably expired. Re-authenticate and re-run.

---

## Step 6: re-run after tuning

If Q4 changed, run the brief again and confirm the section is clean.

Each helper run appends a line to `projects/daily-brief/memory.md`:

```
- <ISO timestamp> Team comms pulled. Platforms: Slack 5, Discord 2. <channel items>, <DMs surfaced>, <bots filtered>, <other DMs counted>.
```

---

## Verification

- [ ] The client has named the platforms they actually use
- [ ] Every platform with Q4 rules either has a live connector or has been removed from Q4
- [ ] Live connectors are read-only, with no send, post, write, or modify scopes enabled
- [ ] `skills/brief-source-comms/SKILL.md` is on disk
- [ ] Q4 has specific rules for each platform in use
- [ ] The brief carries one unified team comms section between urgent inbox and quick wins
- [ ] Eight items or fewer across all platforms
- [ ] No leaked channels, no bot messages
- [ ] The client can read the section in five seconds and act on it
- [ ] `projects/daily-brief/memory.md` has at least one team comms entry

If the section is still noisy after two tuning rounds, stop running the brief at it. Have the client open each platform themselves, look at which channels are genuinely signal, and rewrite Q4 from that ground truth. Two more guesses will not beat one look.

---

## State update

In `_askos/state-daily-brief.md`: stage `"3"` status to `complete`, `next_phase: 4`, stamp `last_session`.

Append to `projects/daily-brief/memory.md`: date, "Phase 3 complete. Platforms wired: [list]. [N] tuning iterations."

---

## Pause point

> "Phase 3 complete. You are 50 percent through, halfway. Phase 4 wires in your task file, about 15 minutes. Type **continue** when ready, or **pause** to stop here."

On **continue**, load `phases/04-add-tasks.md`.
