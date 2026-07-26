# The 4 Cs framework

**This file is canonical. It is the single copy of the scoring rubric. No skill restates it; `audit`, `tune-up` Gate 2, and `level-up` all link here.**

Score the system on a 0 to 100 scale. Four Cs, 25 points each: Context, Connections, Capabilities, Cadence.

The 4 Cs are a **score**. The six stages in `reference/stages.md` are a **build order**. They are related, not identical. The mapping between them is in `reference/stages.md`; do not reinvent it here.

---

## C1: Context (0 to 25)

**Question:** how much does Claude actually know about this person and this business?

Context is the foundation. Without it every skill produces generic output. With it, everything Claude writes sounds like the client wrote it.

| Score | What it means |
|---|---|
| 0 to 8 | `brain/` is missing, or any file still contains unfilled `~~placeholder` text. Claude is working blind. |
| 9 to 16 | `brain/identity.md` and `brain/business.md` hold real content, but `brain/voice.md` has fewer than 3 real writing samples, or three or more of the nine files are still empty. |
| 17 to 22 | All nine `brain/` files hold real content. Writing samples are genuine, not the template examples. `brain/memory.md` has 5 or more entries. |
| 23 to 25 | Everything above, plus `brain/business.md` was updated within the last 30 days, and `brain/memory.md` is appended every working session with no gap longer than 7 days. |

**The nine files that count:**

| File | Holds |
|---|---|
| `brain/identity.md` | Who the operator is, what they care about, how they want to be represented |
| `brain/business.md` | The company, the model, current goals, the 90 day priorities |
| `brain/org.md` | People, roles, who owns what, who approves what |
| `brain/audience.md` | Who is served, their language, their objections |
| `brain/offer.md` | What is sold, at what price, with what promise |
| `brain/voice.md` | Voice rules plus at least 3 real writing samples |
| `brain/ops.md` | How work runs, tool connections, destinations, permission limits, decision rules |
| `brain/memory.md` and `brain/memory-log.md` | Running session log, hot and archived |
| `brain/skills-tour.md` | What this system can do and what has actually been used |

**Scoring rules:**

- **Placeholder cap.** If `~~placeholder` text appears anywhere in `brain/`, cap C1 at 8 regardless of what else is complete. A file that looks filled but is not is worse than an empty one, because downstream skills trust it.
- **Writing samples.** One real sample scores 9 to 13. Three or more real samples score 17 or above. Template samples count as zero.
- **Stale memory deduction.** If `brain/memory.md` was last appended more than 14 days ago, deduct 3 points from wherever the score would otherwise land. Apply this after the band, not inside it.

---

## C2: Connections (0 to 25)

**Question:** how many of the 7 buckets can Claude actually reach?

The seven buckets are Revenue, Customer, Calendar, Comms, Tasks, Meetings, Knowledge. Full descriptions are in `reference/7-buckets.md`.

| Score | What it means |
|---|---|
| 0 to 8 | 0 to 2 buckets reachable. Calendar and email might be on; nothing else is. |
| 9 to 16 | 3 to 4 buckets reachable. Beyond Calendar and Comms, at least one of Tasks, Meetings, or Customer is live. |
| 17 to 22 | 5 to 6 buckets reachable. Most of the working day is visible to Claude. |
| 23 to 25 | All 7 buckets reachable, and permissions are safe: reads act without asking, writes ask first, sends and deletes are blocked or ask. |

**Scoring rules:**

- **Reachable means proven.** The connection is on and Claude successfully pulled live data from it. If that cannot be verified from the settings screen, ask the client to confirm, and say which bucket is unverified in the notes column.
- A bucket whose tool is installed but broken or signed out counts as 0.
- **Unsafe permission penalty.** If any connection has send or delete set to act without asking, deduct 5 points. This is a safety finding, not a style preference. Name the offending connection in the notes.
- Google Calendar alone is Bucket 3. Gmail alone is Bucket 4. Those two are the must-haves; by the end of Stage 3 the client should have both.

---

## C3: Capabilities (0 to 25)

**Question:** how many things can Claude actually do for this client?

Capabilities measure breadth of skills installed **and used**, not installed and forgotten.

| Score | What it means |
|---|---|
| 0 to 8 | Only `onboard` has been run. No other askOS skill has fired. |
| 9 to 16 | askOS skills used regularly, meaning at least one of `morning-brief`, `voice-writer`, or `audit` has run more than once. No outside role plugins installed. |
| 17 to 22 | askOS skills in regular use, plus at least one outside role plugin installed, plus **at least 1 custom skill** built through `add-skill`. |
| 23 to 25 | Everything above, plus custom skills are refined on a cadence: at least one revision or one new skill in the last 30 days, evidenced in `brain/memory.md`. |

**The 27 askOS skills that count as usage:**

| Group | Skills |
|---|---|
| Stage routers | `provision`, `context`, `connect`, `equip`, `operate`, `staff` |
| Cross stage | `audit`, `level-up`, `tune-up` |
| Stage 1 and 2 workers | `brand`, `onboard`, `scaffold` |
| Stage 3 and 4 workers | `browse-connectors`, `browse-skills`, `add-skill`, `optimize` |
| Stage 5 workers | `morning-brief`, `brief-source-comms`, `voice-writer`, `tidy-downloads`, `onboard-daily-brief`, `onboard-file-organization` |
| Stage 6 workers | `wf-map`, `wf-job-description`, `wf-agent-build`, `wf-validate`, `wf-roster` |

**Scoring rules:**

- Evidence comes from `brain/skills-tour.md` and `brain/memory.md`. If neither records a run, it did not happen.
- A skill installed but never run scores the same as a skill not installed. Count runs, not inventory.
- `brief-source-comms` only ever runs as a helper inside `morning-brief`. Do not count it separately; count the parent.
- A custom skill counts if the client can say what it does and roughly when they last used it. If they cannot, it does not count.

---

## C4: Cadence (0 to 25)

**Question:** how much of this system runs on its own, and how much only runs when someone remembers to ask?

Cadence is what separates an operating system from a chat window. The morning brief should arrive without being asked. The weekly tune-up should happen on a schedule.

| Score | What it means |
|---|---|
| 0 to 8 | Nothing scheduled. Every skill runs only when manually triggered. |
| 9 to 16 | The morning brief is scheduled and confirmed firing. Nothing else. |
| 17 to 22 | Morning brief and weekly tune-up both scheduled and firing, plus at least one other recurring task. |
| 23 to 25 | Several recurring tasks firing reliably, **and** a miss is caught rather than lost: the daily watchdog is running per `lib/multica.md`, or the host is always on. |

**Scoring rules:**

- **Firing means confirmed.** The client, or a log, confirms it ran at least once on schedule. Set up is not firing.
- Scheduled tasks do not retry and do not notify on failure. If nothing is watching for misses, cap C4 at 8 no matter how many tasks exist. A schedule nobody checks is a schedule that quietly stopped.
- A quarterly review of tool connections, held as a recurring calendar event, counts. Award 1 to 2 bonus points inside the 25 point ceiling if it exists.

---

## Computing the total

1. Score each C independently against the bands above.
2. Apply the deductions: the C1 placeholder cap, the C1 stale memory deduction, the C2 unsafe permission penalty.
3. Add the four: Context plus Connections plus Capabilities plus Cadence, out of 100.
4. Compare against the most recent audit entry, in `brain/memory.md` or its archive `brain/memory-log.md`, and report the delta. If there is no prior entry, say so and call this the baseline.

**Interpreting the total:**

| Range | Reading |
|---|---|
| 0 to 30 | Foundation phase. Fix Context first. Nothing else works well without it. |
| 31 to 55 | Building phase. At least two Cs are solid. Push the lagging one. |
| 56 to 75 | Operational. The system works. Tune-up will find the next leverage point. |
| 76 to 90 | Optimized. Rare. Keep refining the custom skill layer. |
| 91 to 100 | Infrastructure grade. The morning runs itself. Claude is a genuine partner in the business. |

---

## Finding the top gap: leverage, not lowest score

**Read this before naming any gap. It is the most commonly broken rule in the rubric.**

**The top gap is the C where one specific change produces the highest return. It is NOT automatically the lowest-scoring C.** Leverage means impact times frequency. A small fix to something that runs every day beats a large fix to something that runs twice a year.

### Worked example

A client scores:

| C | Score |
|---|---|
| Context | 22/25 |
| Connections | 11/25 |
| Capabilities | 18/25 |
| Cadence | 19/25 |
| **Total** | **70/100** |

Connections is the lowest score, but that alone does not decide it. Look at what one change buys:

- **Context at 22.** The only thing missing is a third writing sample. One more sample moves Context to 23 and slightly improves drafts that already sound right. Impact: small. Frequency: a few drafts a week. **Low leverage.**
- **Connections at 11.** The Tasks bucket is empty, and the client said in Stage 2 that their work lives in a project board. Connecting it moves Connections to roughly 16, and it adds a Tasks section to the morning brief that fires every weekday. Impact: large. Frequency: daily. **Highest leverage.**

**Name Connections as the top gap**, and name it specifically: "connect your Tasks tool, so the morning brief shows what is actually due today." Not "Connections is low."

The same logic runs the other way. If Cadence is 6 because nothing is scheduled and everything else is strong, Cadence is the gap, because putting the morning brief on a schedule converts a system that must be remembered into one that arrives.

### Rules for naming the gap

- Name **one** gap, not a ranked list of four.
- Name the **specific change**, not the C. "Add a Tasks connection" beats "improve Connections."
- Say what it unlocks, in one clause, in terms of something the client already does.
- Cite the evidence. "You told me in Stage 2 that tasks live in your project board" is a reason. "Your score is low" is not.
- Lead with the highest-leverage move even if it is the bigger job. The client can say it is too big and you downshift. Leading with the small safe move wastes the audit.

Offer the next step as a typed word, never a lettered menu:

> "Type **fix it** to do this now, or **wait** to hold it for the weekly tune-up."
