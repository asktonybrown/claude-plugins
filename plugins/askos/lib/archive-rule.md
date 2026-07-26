# The memory archive rule

**Every skill that appends to `brain/memory.md` runs this check immediately afterward, in the same turn. No exceptions, no restating it locally.**

## The rule

`brain/memory.md` is the hot file. It holds at most **30 entries**, where an entry is a block beginning with a heading of the form `### YYYY-MM-DD`.

After appending, count the `### YYYY-MM-DD` headings. If the count is above 30:

1. Take the oldest entries, from the top, until 30 remain.
2. Append them, in their original order, to the end of `brain/memory-log.md`.
3. Create `brain/memory-log.md` if it does not exist.
4. Remove them from `brain/memory.md`.
5. Say nothing.

Order is preserved end to end: oldest at the top of `memory-log.md`, newest at the bottom of `memory.md`. Reading the archive then the hot file gives the full history in sequence.

**Nothing is ever deleted.** Rotation moves entries between two append-only files. A skill that finds itself shortening, summarizing, or rewriting an entry to save space has misread this rule.

## The two files

| File | Contains | Read by |
|---|---|---|
| `brain/memory.md` | The most recent 30 entries | Every skill that needs recent context: `morning-brief`, `voice-writer`, `level-up`, the stage routers, the daily work skills |
| `brain/memory-log.md` | Everything older, oldest first | `audit` and `tune-up` only, and only when they need the long view |

The split exists so recent context stays cheap to read. A skill that fires every weekday should not pay to load two years of history to find out what happened yesterday. A skill that scores the system quarterly should still be able to see the whole trail.

`audit` and `tune-up` read `memory-log.md` **if it exists** and skip it silently if it does not. A missing archive means the client has fewer than 30 entries, which is normal and not a finding.

## It runs silently

Do not narrate the rotation. Do not report "archived 4 older entries." Do not ask permission. The client sees one memory file in their workspace and never has to think about the second one.

The only time rotation is mentioned to a human is when it fails: the archive file could not be written, or the hot file could not be rewritten. Then say what failed, in one line, and stop rather than leaving both files in a half-rotated state.

## Who runs it

Six skills append to `brain/memory.md` in the normal course of work, and each runs the check as the last thing it does:

| Skill | Appends after |
|---|---|
| `morning-brief` | Generating the brief |
| `voice-writer` | Saving a draft |
| `audit` | Recording the score and the deferral |
| `tune-up` | Gate 5, the log gate |
| `level-up` | Recording the prescribed move |
| `tidy-downloads` | Recording an approved move plan |

Every stage router also appends one line per dispatch or deferral, per step 5 of `lib/stage-router.md`, and runs the same check.

The rule is one line at the call site:

> Append the entry, then run the archive check per `lib/archive-rule.md`.

Nothing else is copied. If a skill contains a restatement of the 30 entry threshold, delete it and link here instead.

## Why this lives in `lib/`

Two reasons, and the second is the one that matters.

**It is shared logic.** Six skills plus six routers depend on identical behavior. A threshold that reads 30 in one skill and 25 in another produces a hot file whose size depends on which skill last touched it, which is the kind of bug nobody reports because nothing visibly breaks.

**It used to live inside the client's own memory file, where an edit could delete it.** In the reference implementation the rotation rule was written as an "auto-archive" section at the bottom of `memory.md` itself, and every skill was told to follow "the rules in `memory.md`." That file is the client's. They open it, they read it, and the rule looked like documentation rather than code. Deleting it, or trimming the file, or replacing it from a template silently removed the behavior from twelve skills at once. Worse, the rule was stored in the same file it governs, so the first rotation past 30 entries could push the rule itself out of view.

Operating logic does not belong in user-editable content. `brain/` is the client's; `lib/` is the system's. Anything a client could plausibly delete while tidying their own notes must not be load bearing.

If the client's `brain/memory.md` template still carries a descriptive note about archiving, that is fine as an explanation of what they will see. It is not the rule. This file is the rule.
