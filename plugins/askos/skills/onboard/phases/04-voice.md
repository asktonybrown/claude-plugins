# Voice

**What this phase does:** Builds the file that protects how the client sounds, and drops the running log in place. Claude reads the voice file before drafting anything that goes out in the client's name. This phase closes out the heavy dossier work.

**Time:** 20 minutes.

**Output:** `brain/voice.md` from `templates/brain/voice.md`, and `brain/memory.md` from `templates/brain/memory.md`.

**Reads:** both templates, `reference/anti-ai-kill-list.md`, `brain/identity.md`, and `onboard.interview_path`.

---

## Step 1: Greet and gate on the samples

Read `onboard.interview_path`. Do not re-ask it.

Say:

> "Voice. This is the file that stops drafts sounding like a machine wrote them. About twenty minutes.
>
> You need at least three things you have actually written. Real ones: a client email, a post, a section of your site, a newsletter. Warts included, because the warts are the part that sounds like you.
>
> Type **go** when you have three in front of you."

Wait for **go**. If they say they only have one or two, do not start the interview. Read Step 4 now and say the refusal line early, so they know before spending twenty minutes.

## Step 2: The interview

Seven questions, one message each.

1. "Describe your writing voice in one sentence. Or name three people whose writing you would happily be mistaken for."
2. "Three to five words for how you do sound. Then three to five for how you do not."
3. "Five to ten words or phrases you actually use. Then the ones you refuse to use."
4. "Emoji: yes or never? And do you write in bullets or paragraphs by default?"
5. "What do you do when you write that other people do not? A signature move."
6. "What specifically bothers you about AI-written text?"
7. "How do you refer to your customers and to your product? The exact words, because getting this wrong is the tell."

## Step 3: Collect the samples

Ask for them one at a time, not all at once:

> "Paste the first one. Tell me what it is and roughly how long."

For each sample, read it for rhythm, sentence length, punctuation habits, paragraph shape, how they open and how they close. Say one specific thing you noticed before asking for the next. That tells the client you are actually reading, and it usually shakes loose a better fourth sample.

Repeat until you have three. Four is better. Stop at five.

## Step 4: Three real samples, or the file does not get written

**Refuse to complete this phase on fewer than three real samples.** Not a soft nudge, an actual stop.

If they offer two, say exactly this and then wait:

> "I can save what we have, but I am not going to call the voice file done on two samples: two samples average into a voice that matches neither, and every draft after this inherits that. Bring a third whenever you have one and type **continue voice**."

Then write what exists to `brain/voice.md` with the third sample block left as a `~~placeholder`, set `phases.voice.status: in_progress`, log it as an open loop, and stop the phase. Do not advance `next_phase`.

Text the client generated with AI does not count as a sample, and neither does something they wrote today specifically to be a sample. Ask where each one came from if you are unsure.

## Step 5: Draft, review, save

Part 1 of the template is theirs: tone, rhythm, punctuation, vocabulary, structure, signature moves, then the sample blocks pasted in verbatim.

Part 2 is the kill list, and it is not copied into the file. The canonical list lives in `reference/anti-ai-kill-list.md`, maintained in one place so an update reaches every client. The file links to it and records only two client-specific things: which entries are fine in this person's voice, and which extra bans they want on top.

Two rules to state out loud while drafting:

- **The samples outrank the rules.** When a stated rule and the samples disagree, the samples win, because people describe their writing less accurately than they do it.
- **No em dashes, ever.** Not in the voice file, not in any draft produced from it. Comma, colon, semicolon, or a full stop.

Show as a code block, iterate until they type **looks good**, clear every `~~placeholder`, and save to `brain/voice.md`.

## Step 6: Drop the running log

Copy `templates/brain/memory.md` to `brain/memory.md` if it does not exist. If it does exist, and it will, because earlier phases have been appending to it, leave every entry alone and just delete the dated example entry from the template if it is still there.

Say:

> "`brain/memory.md` is my notebook, not yours. I add one entry each session. You never have to write in it, and you never have to prune it: it keeps the last thirty entries and everything older moves to an archive file on its own."

## Step 7: Verify

Say:

> "Open a fresh task and type: **summarize what you know about me, my business, and how I write, in three sentences**. It should use your actual words. If it sounds generic, something did not save. Tell me what you get."

Wait. If it is generic, check that the three `brain/` files exist and hold real content.

## Step 8: Log

```
### YYYY-MM-DD - Voice built, running log in place

- **What we worked on:** Built `brain/voice.md` from seven questions and <N> real writing samples. Put `brain/memory.md` in place.
- **Files touched:** `brain/voice.md`, `brain/memory.md`.
- **Decisions made:** Voice in one line: <quote>. Words they refuse: <list>. Kill-list exceptions: <list or none>.
- **Open loops:** <e.g. "third writing sample still outstanding", or "none">
- **Next time do:** Connectors phase.
```

Then run the archive check per `lib/archive-rule.md`.

## Step 9: State update

- `phases.voice.status: complete`, or `in_progress` if the sample count is short
- `next_phase: connectors`, only if complete

## Step 10: Hand off

Say:

> "Voice done. Three of nine, and that was the heavy part.
>
> Next is **Connectors**: I walk you through the seven kinds of tool every business has, then we switch on your calendar and your email with safe permissions. About twenty minutes, mostly clicking rather than typing.
>
> Type **continue** to keep going, or **pause** to stop here."

The dossier is the biggest lift in the whole install. Plenty of clients pause here and come back the next day, and that is the design working, not the client failing.
