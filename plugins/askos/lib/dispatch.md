# The dispatch contract

**This is the only way one askOS skill invokes another. Three patterns, nothing else. A skill that invents a fourth is a bug.**

Cross-skill calls are where multi-skill systems rot. Two skills each think the other is driving, both ask the client the same question, or one silently produces nothing and the parent reports success. The three patterns below each fix a different version of that.

Pick by asking one question: **who owns the rest of this turn?**

| Pattern | Owner after the call | Use when |
|---|---|---|
| A. Gated handoff | The target | The target will do substantial work and the client should agree first |
| B. Silent helper | The parent | The parent needs a piece of content it cannot produce itself |
| C. Lateral redirect | Nobody yet, the client decides | The client asked for a near neighbor of what this skill does |

---

## The argument format

All three patterns pass context the same way: a plain key and value block, one pair per line, placed at the top of the invocation. No nesting, no arrays, no settings-file syntax.

```
skill: <target-skill-name>
company: <entity code, resolved per lib/supabase.md>
reason: <one clause, why this is being invoked>
<key>: <value>
<key>: <value>
```

Rules:

- **`company` is mandatory on every invocation.** The target does not re-resolve it. Re-resolving inside a target is how a two-skill chain ends up writing to two different companies.
- **`reason` is mandatory.** It is what the target quotes back if it has to explain itself, and it is what gets logged.
- Keys after the first three are pattern specific and named by the target. A target documents the keys it accepts; a parent passing an undocumented key gets it ignored, not an error.
- Values are single line plain text. Anything longer than a line is a file path, not a value.
- Never pass a secret. Pass the name of the secret per `lib/supabase.md`.

---

## Pattern A: gated handoff

The parent stops, explains, waits for a typed word, then hands over completely.

**Use when** the target will spend real time, write files, change settings, or ask the client several questions. Every stage router uses this to reach its workers. `level-up` uses it to reach the stage that owns the prescribed move.

### The four steps

**1. Describe what the target will do.** Two or three lines, concrete, in the client's terms. Not "I'll run the onboard skill." Say what happens to them.

**2. Name it.** Say the skill name plainly so the client learns the vocabulary and can invoke it directly next time.

**3. Wait for the typed word.** Bold, literal, never a lettered menu.

> "`onboard` walks you through nine short files that teach Claude your business. About 60 minutes, and you can stop between any two.
>
> Type **go** to start, or **skip** to leave it for now."

**4. On the word, invoke with context. On anything else, log and stop.**

### The return contract

**The target owns the rest of the turn. The parent does not resume.**

After invoking, the parent produces no further output: no summary of what the target did, no "let me know how that went," no follow up question. If the parent has something to say afterward, it belonged before the gate.

On **skip**, the parent does not invoke. It appends one line to `brain/memory.md` recording the deferral and the reason, runs the archive check per `lib/archive-rule.md`, and names the next action after the skipped one.

The target, for its part, must not re-ask the gate. The client already typed the word. A target that opens with "are you ready to begin?" has made the gate worthless.

---

## Pattern B: silent helper invocation

The parent calls a helper mid-work, gets back a formatted string, drops it into its own output, and keeps going. The client never sees the seam.

**Use when** the parent needs one section of content that depends on tools or logic the parent should not carry. `morning-brief` calling `brief-source-comms` for the team messages section is the reference case.

### The invocation

```
skill: brief-source-comms
company: ASK
reason: populate the Team comms section of today's brief
lookback_hours: 18
platforms: from brain/ops.md
```

### The return contract, which is strict

A helper returns **a formatted markdown fragment and nothing else**. Specifically it must not:

- ask the client anything, ever, in any mode
- write files, upload to Drive, or record a deliverable row
- append to `brain/memory.md`
- add preamble, sign off, or an explanation of what it did
- emit a heading above the level the parent asked for

The parent owns the whole output: the headings around the fragment, the save, the memory entry, and everything in `lib/output-contract.md`. The helper is a function, not a skill that happens to be called by another skill.

A helper that finds it has nothing to report returns an empty string, not a sentence saying it found nothing. The parent decides whether an empty section is skipped or labeled.

### Degraded output is mandatory

**Every Pattern B call site must state, in the parent, exactly what the parent emits if the helper is missing, fails, or times out.** Not "handle the error." The literal replacement text.

This is not optional and it is not defensive coding. Helpers go missing for ordinary reasons: a partial install, an older plugin version, a tool connection the client turned off. Without a stated fallback the parent either halts mid brief or, worse, emits a section heading with nothing under it, which reads as "you had no messages today" when the truth is "I could not look."

Write it at the call site like this:

> Invoke `brief-source-comms`. If it is unavailable or returns an error, emit this line in place of the section and continue:
> `Team comms unavailable. Check that your messaging tools are still connected.`

The rule of thumb: the degraded line must be distinguishable by the client from a genuine empty result. "No messages" and "could not check messages" are different facts and must never render the same way.

### The recursion warning

**Multica does not block indirect recursion.** A parent that calls a helper that calls the parent will run until the 2.5 hour task timeout, burning the whole budget, and the outer skill will report nothing.

Direct self-invocation is caught. `A` calling `A` fails fast. `A` calling `B` calling `A` does not, and neither does any longer cycle.

So:

- **A helper must never invoke its parent.** Not conditionally, not "only if context is missing," not to re-resolve a company.
- A helper should not invoke another helper. One level. If a helper needs a second helper, the composition belongs in the parent.
- If a helper is missing context, it returns the degraded string. It does not go looking for the skill that would have supplied it.

There is no runtime guard for this. The only protection is the rule.

---

## Pattern C: lateral redirect

Two skills sit next to each other and the client asked for the wrong one. The skill that fired says so, names the right one, and lets the client choose.

**Use when** the request is a near neighbor, not a subtask. `browse-skills` when the client actually wants a custom skill built, so `add-skill`. `tidy-downloads` when the client wants the whole thing on a schedule, so `onboard-file-organization`. `audit` when the client wants the fix rather than the score, so `tune-up`.

**Do not use it** for a genuine subtask. That is Pattern A. The test: if the client would reasonably expect both skills to run, it is a handoff. If only one of the two should run, it is a redirect.

### The shape

Three lines. What this skill does, what the neighbor does, the typed word.

> "`tidy-downloads` sorts a folder once and shows you the plan first.
> If you want it to run every week without asking, that is `onboard-file-organization`, about 10 minutes to set up.
>
> Type **tidy** for the one-time cleanup, or **schedule** to set up the recurring version."

### The return contract

**Neither skill owns the turn until the client types.** The redirecting skill does no work in the meantime: no partial output, no "I'll start on this while you decide."

On the word that selects the neighbor, invoke it with the same context block, carrying `reason: redirected from <this-skill>`. On the word that keeps the current skill, continue normally.

Redirect at most once per turn. A skill that redirects to a skill that redirects again is a maze, and the client types nothing and leaves. If two redirects seem necessary, the first skill picked the wrong neighbor.

---

## Rules that apply to all three

- **Resolve the company once, at the top of the chain, and pass it down.** Per `lib/supabase.md`. A target that re-resolves can land on a different row.
- **Log at the point of decision, not the point of work.** The skill that offered the gate logs what was chosen. The target logs what it produced. Two entries, not one, and not zero.
- **A skill invoked headless must not use Pattern A or Pattern C.** Both wait for a typed word and there is nobody to type it. See `lib/multica.md`. Pattern B is the only one safe in both modes, which is why helpers exist.
- **Name the target in output, always.** Every invocation is a chance for the client to learn what this system contains. Silent magic is worse than a named skill, even when it is smoother.
