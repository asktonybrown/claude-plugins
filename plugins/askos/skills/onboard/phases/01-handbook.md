# Handbook

**What this phase does:** Writes the rulebook Claude loads at the start of every session, saves it into the workspace, and walks the client through pasting the same text into their global instructions setting.

**Time:** 10 minutes.

**Output:** `claude.md` at the workspace root, plus the same content saved in the client's global instructions.

**Reads:** nothing. This is the first phase and it assumes an empty workspace.

---

## Step 1: Greet and gate

Say:

> "Handbook. This is the rulebook Claude reads before every session: how to talk to you, what never to do, and what matters most. About ten minutes. Type **go** to start."

Wait for **go**.

## Step 2: Five questions, one at a time

Do not ask the next until the current one is answered. If the client stalls, offer a default and ask whether it fits.

1. "What is your name, your role, and one sentence on what you do?"
2. "How do you want me to talk to you? Tone, how long you want answers to be, and two or three things AI tools do that annoy you."
3. "What are three things I should never do?" Examples if they need them: send an email without showing it first, use emoji, add a dash in the middle of a sentence.
4. "What are three safety rules that are not negotiable?" Examples: never delete a file, never contact a client directly, never spend money.
5. "US or UK English, and anything else about how you write?"

## Step 3: Draft it

Build the handbook from their answers, in this order:

1. **Who I am.** Name, role, the one-sentence description.
2. **How to talk to me.** Tone, length, the annoyances to avoid.
3. **Never do.** The three from question 3, written as instructions.
4. **Safety rules.** The three from question 4.
5. **Where my context lives.** A short pointer table: identity in `brain/identity.md`, the business in `brain/business.md`, voice rules in `brain/voice.md`, what happened last session in `brain/memory.md`. **Say to open the file the task needs, not all of them.**
6. **Language.** US or UK English, and the no-em-dash rule, which is not optional for any askOS client.

**Do not write a directive that says to read every file in `brain/` before responding.** That instruction shipped in the version this was ported from and it is the known cause of the slow first response: nine file reads on every turn, most of them irrelevant to the question asked. The pointer table does the same job for the cost of one read. If the client's existing global instructions already contain such a line, remove it while you are in there and tell them why in one sentence.

Show the draft as a code block. Say:

> "Here is your handbook. Read it. If something is off, tell me what to change. Otherwise type **looks good**."

Iterate until they approve.

## Step 4: Save it in two places

On approval:

1. Write the content to `claude.md` at the workspace root.
2. Say: "Now paste the same text into your settings so Claude loads it in every session. Open Settings, then the global instructions field, select everything that is there, replace it with this, and save. Tell me when that is done."
3. Wait for confirmation. If they say the field already had content, ask them to paste the old content back to you first, so nothing is lost, then merge anything worth keeping into `claude.md` too.

## Step 5: Verify

Say:

> "Open a fresh task and type: **summarize how I want you to work with me**. It should answer using your own words, not generic AI talk. Tell me what it says."

If the answer is generic, the settings field did not save. Have them check it. This fails on the first try often enough to be worth testing.

## Step 6: Log

Append to `brain/memory.md`, in the five-field shape from `templates/brain/memory.md`:

```
### YYYY-MM-DD - Handbook written

- **What we worked on:** Wrote the session handbook and saved it to global instructions.
- **Files touched:** `claude.md`, global instructions.
- **Decisions made:** Tone: <their words>. Never do: <their words>. Safety rules: <their words>.
- **Open loops:** none
- **Next time do:** Identity phase.
```

Then run the archive check per `lib/archive-rule.md`. Say nothing about it.

## Step 7: State update

In the `onboard:` block of `_askos/state.md`:

- `phases.handbook.status: complete`
- `next_phase: identity`

## Step 8: Hand off

Say:

> "Handbook done. Claude now knows the basics of how you want to work.
>
> Next is **Identity**: who you are, what the company is, and what you stand for. About fifteen minutes. It is the first of the files that live in `brain/`, and it is where I will ask whether you want to answer questions cold or see a filled-in example first.
>
> Type **continue** to keep going, or **pause** to stop here."

On **pause**, stop. Tell them "continue onboarding" picks up at Identity.
