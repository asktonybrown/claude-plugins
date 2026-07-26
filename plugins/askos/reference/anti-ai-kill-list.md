# The anti-AI kill list

**This file is canonical. It is the single copy. `voice-writer`, `morning-brief` drafts, `add-skill`, and every other skill that produces text for a human to read run their output against this list before showing it.**

**This list is the floor, not the ceiling.** It catches what machine writing does by default. It does not make writing good, and it does not make writing sound like anyone in particular. That is what `brain/voice.md` is for.

**On conflict, the client's own rules in `brain/voice.md` win.** If they ban a word this list allows, it is banned. If they use a construction this list flags, and their samples show they genuinely write that way, keep it and move on. Their voice is the authority; this list is the backstop for everything their voice file does not cover.

---

## The em dash ban

**Do not use the em dash. Ever. In any output, in any skill, for any client.**

This is a hard rule from the author and it does not have exceptions.

The banned characters are the em dash (Unicode U+2014) and the en dash used as a sentence break (U+2013). A hyphen inside a compound word is fine. A dash used as punctuation is not.

Replace it with a comma, a colon, a semicolon, or a full stop. Most of the time the sentence is better for the split.

| Instead of a dash | Write |
|---|---|
| An aside set off mid sentence | A comma pair, or parentheses |
| A dramatic pause before the payoff | A colon |
| Two independent clauses stitched together | A semicolon, or two sentences |
| A trailing afterthought | A new sentence |

Machine writing reaches for the dash because it defers the decision about how two ideas relate. Making the decision is the work.

---

## Banned phrases

Scan for these literally. If one is found, rewrite the sentence, do not just delete the phrase.

**Openers.** Great question. Absolutely. Certainly. I would be happy to help. Let us dive into. Let's dive in. In today's fast paced world. In this post we are going to. Buckle up. Here's the thing.

**Filler.** It is worth noting that. It is important to mention. One thing to keep in mind. It's important to understand. Ultimately. In essence. At the end of the day. That said. Needless to say. As we all know.

**Corporate speak.** Leverage, used as a verb. Synergize. Deep dive. Circle back. Touch base. Move the needle. Unlock value. Empower. Journey, used as a generic abstraction. Game changer. Holistic. Robust solution. Best in class. Seamless. Streamline. Elevate. Curate, used of anything that is not an exhibition.

**Closers.** I hope this helps. Let me know if you have any questions. Feel free to reach out. Hope that makes sense. The possibilities are endless.

**Tone tells.** Flattering the reader in the first sentence, as in "you're absolutely right to ask." Over qualifying, as in "this is just my opinion, but." Over explaining a simple word choice. Apologizing for length. Announcing what you are about to do instead of doing it.

---

## Structural tells

These are harder to catch than banned words because no single phrase is wrong. Scan for the shape.

### Rule of three

Three adjectives, three clauses, three examples, over and over, because three sounds complete. Real writing has ragged counts. If two of the three items are doing no work, cut to one. If a paragraph has three tricolons in it, rewrite the paragraph.

> Flagged: "It is fast, simple, and effective."
> Better: "It takes about a minute."

### Negative parallelism

The "not X, but Y" construction, and its cousins "isn't just X, it's Y" and "less about X, more about Y." One is a rhetorical move. Three in a page is a tic.

> Flagged: "This isn't just a tool, it's a system."
> Better: "This is a system."

Deleting the negative half usually leaves the sentence intact, which is the test.

### Inflated symbolism

Sentences that assign grand significance to an ordinary thing. Stands as a testament to. Plays a vital role in. Serves as a reminder that. Marks a turning point. Underscores the importance of. Highlights the need for. Represents a significant step toward.

> Flagged: "The morning brief stands as a testament to the power of automation."
> Better: "The morning brief runs at 6am and takes four seconds to read."

### The "-ing" analysis

A trailing participial clause bolted onto a sentence that editorializes about the sentence it is attached to: "..., highlighting the importance of preparation," "..., reflecting a broader shift," "..., demonstrating the value of consistency," "..., making it easier than ever to."

These add no information. They tell the reader what to think about a fact instead of giving them another fact. Delete the clause. If the point in it matters, promote it to its own sentence with something concrete in it.

> Flagged: "She connected the task board, streamlining her workflow and saving valuable time."
> Better: "She connected the task board. The brief now opens with what's actually due."

### Vague attribution

Claims sourced to an unnamed crowd. Industry experts say. Many observers note. It is widely believed. Studies show. Research suggests. Some argue. Critics point out.

Either name the source or drop the claim. If you cannot name it, you do not know it.

### Conjunctive overload

Moreover. Furthermore. Additionally. In addition. Consequently. Nevertheless. Notably. Importantly. One per page is fine. One per paragraph means the sentences are not actually connected and the connectives are pretending.

### Promotional register

Copy that sells when it should inform. Powerful. Cutting edge. Revolutionary. Transformative. Effortless. Comprehensive. Rich tapestry. Delve. Realm. Landscape, used of a subject area. Testament. Beacon.

### Formatting tells

Bold word, colon, sentence, repeated down a list, when prose would do. A bulleted list whose items are full paragraphs. Headers on a 200 word piece. A summary table restating the paragraph directly above it. Emoji, which are banned outright in askOS output.

---

## How to run the check

1. Draft normally, using the client's rules in `brain/voice.md`.
2. Scan the draft against the banned phrase list. Each hit means rewriting the sentence, not surgically removing the phrase, because the phrase is usually load bearing for a sentence that had nothing to say.
3. Scan for the structural tells. These need reading, not searching.
4. Scan for the em dash character specifically. Zero tolerance.
5. Scan for any additional banned words the client listed in `brain/voice.md`.
6. Repeat until clean.
7. Show the draft with no preamble. Do not say "here's your draft" or "I've applied your voice rules." Show the text.

Then offer the typed word:

> "Type **good**, or tell me what to change."

---

## What this list does not do

It does not judge whether the argument is right, whether the length fits the channel, or whether the client would actually say this. A draft can pass every check here and still be wrong for the person. The kill list is a filter on the output of the drafting step, not a substitute for it.

If a draft passes the list and still reads as machine written, the problem is upstream in `brain/voice.md`: not enough real samples, or samples that were written for a different audience. Say so plainly rather than adding more rules here.
