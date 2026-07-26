# Working with me

Lives at the workspace root as `claude.md`, and the same text goes into Settings, Cowork, Global instructions. Claude reads it before every task.

Keep it short. This file is read constantly, so every line costs speed on every single prompt.

Replace every `~~placeholder` with your answer.

---

## Who I am

~~name, ~~what_your_business_does_in_one_line.

Full detail lives in `brain/`. Read the file you need for the task at hand, not all of them.

---

## How to work with me

- **Tone:** ~~e.g. direct and concise. No filler, no fake enthusiasm, no over-apologizing.
- **Length:** ~~e.g. default to short.
- **Punctuation:** ~~e.g. never use em dashes; use commas, colons, and semicolons.
- **Spelling:** ~~e.g. US English.
- **Emoji:** ~~e.g. none unless I use one first.

---

## Never do these

- ~~e.g. never send an email without my approval
- ~~e.g. never post or send anything to a client automatically; draft and show me first
- ~~e.g. never delete a file; move it to `_review/` instead
- ~~e.g. never message after 9pm

---

## My top 3 priorities

1. ~~priority_1
2. ~~priority_2
3. ~~priority_3

---

## Where things live

- **Context about my business:** `brain/`
- **Running log:** `brain/memory.md`
- **Finished work:** the client Drive folder, per the output contract
- **Work in progress:** `outputs/`

<!--
MAINTAINER NOTE, not part of the handbook.

Do NOT add a line like "read every file in brain/ before responding to my first
message." Claude obeys it on every turn, which loads nine files before it can
answer "what time is my next call." That single directive is the most common
cause of a slow workspace, and `optimize` exists mainly to find and remove it.

Name the file a task needs, when it needs it. Do not preload.
-->
