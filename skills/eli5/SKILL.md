---
name: eli5
description: >-
  Use when the user runs /eli5, or asks to explain something more simply:
  "explain like I'm five", "explain this simpler", "what is X in plain words",
  "I don't get it". Explains a term, technology, tool, solution, or anything
  discussed earlier in the conversation in about half a page: what it is, the
  main problem it solves, and how, for a reader with little context or time.
argument-hint: "[term or topic; defaults to the latest topic in the conversation]"
user-invocable: true
---

# Explain it simply

Explain one thing so that someone with little context and no time gets the
point quickly: what it is, why it matters, and roughly how it works.

## Pick the subject

- If the user names a term or topic, explain that.
- Otherwise, explain the main subject of the latest discussion: the technology,
  change, or solution the conversation has been about. If several are
  equally plausible, pick the most central one and name it in the first line.
- Use what the conversation already established (the user's repo, team,
  incident, or PR) to make the explanation concrete, but don't assume the
  reader remembers the details.

## How to write it

- Keep it to about half a page. Lead with the value: the reader should get the
  point from the first two sentences.
- Plain words. Avoid jargon; when a technical term is unavoidable, explain it
  in a few words the first time it appears.
- One everyday analogy if it helps, but not a stretched one.
- No deep details, edge cases, history, or caveats unless they are the point.
- Add a short code snippet, a small diagram (Mermaid or ASCII), or a link to a
  picture only when it makes the idea clearer than words would. Keep any
  snippet to a few lines.
- If you aren't sure about a fact, leave it out rather than guess.

## Output

Use this shape, with short sections and no extra preamble:

**What it is**: one or two sentences.

**The problem it solves**: what goes wrong, or is hard, without it, and who
feels it.

**How it works**: the core idea in three to five sentences or bullets, plus an
optional snippet or diagram.

**Want to go deeper?**: two to four pointers: official docs or a well-known
article (with links when you know them to be correct), the internal docs,
code, or people to look at when the topic is internal, and the key terms or
questions to search for next.
