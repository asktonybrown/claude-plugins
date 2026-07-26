# memory.md: The Running Log

Lives in `brain/memory.md`. Claude writes it, you read it. Skills that need recent context read it when they fire and append one entry at the end of each working session.

You do not fill this file in by hand. There are no `~~placeholders` to replace. Leave the headers alone, because skills look for them.

---

## Session log

One entry per working session, newest at the bottom, in this exact shape:

```
### YYYY-MM-DD - <one-line title>

- **What we worked on:** <1 to 2 sentences>
- **Files touched:** <paths created or edited>
- **Decisions made:** <the calls the user made, in their words where possible>
- **Open loops:** <anything unfinished worth remembering next session>
- **Next time do:** <one concrete next step, or "nothing pending">
```

Five fields, always all five. A field with nothing in it says "none", it does not get dropped. A skill reading this file expects the same shape every time.

The date is ISO, `YYYY-MM-DD`. The separator between date and title is a plain hyphen with a space either side.

---

### 2026-01-15 - Example entry, delete once you have real ones

- **What we worked on:** Installed askOS, ran `/provision` and `/onboard`, filled the nine brain files.
- **Files touched:** `brain/identity.md`, `brain/business.md`, `brain/voice.md`, `brain/ops.md`, `_askos/state.md`.
- **Decisions made:** Entity code is ASK. Primary offer is the 6-week framework, not the 30-day sprint. Claude drafts client emails but never sends.
- **Open loops:** `brain/voice.md` has two writing samples, needs a third. `brain/org.md` has 19 unstaffed teams.
- **Next time do:** Run `/audit` for a baseline 4 Cs score, then take whatever `/level-up` names first.

---

## Rules Claude follows when writing here

- **Append only.** Never rewrite, reword, or delete a past entry.
- **One entry per session.** A session that produced nothing gets no entry. Do not write "nothing happened."
- **Specific, not general.** "Primary ICP is solo coaches at $5K to $30K per month" beats "discussed positioning."
- **Quote the user on decisions.** Their words survive translation better than your summary of them.
- **No em dashes**, here or anywhere else in askOS.
- **Never put a secret in an entry.** Not a key, not a password, not a client's personal data.

---

## Size cap

**This file holds a maximum of 30 entries.** Past that, the oldest entries move out to the archive so the file stays cheap to read at the top of every session.

The archive rule, including where entries go, the ordering, and which skills read which file, is defined in `lib/archive-rule.md`. It is not restated here. Skills that append to this file apply that rule on every write, and the user never has to think about it.
