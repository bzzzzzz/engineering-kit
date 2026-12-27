---
name: design-brief
description: >-
  Use when the user runs /design-brief, or asks for a brief to agree on
  before something is designed or planned: "write a brief for this", "a
  one-pager to align with the other team", "pre-design for X", "the why and
  the what before we design it". Writes the brief as a file of its own, in
  the shape of engineering/documents/brief.md: what is being done, why, in
  what scope, roughly how, on which assumptions and accepted risks, and how
  we'll know it worked, plus a section only for what the partners must agree
  on now, such as a key workflow, an idea or an implementation choice that
  changes the scope. Iterates until the owner agrees to the text. Not the
  design itself: /design, /design-architecture and /design-one-shot write
  their own brief first, or take an agreed one from here.
argument-hint: "<what it's about, the goals, and who must agree> [path]"
user-invocable: true
---

# Design brief

$ARGUMENTS

Before a design is worth working out, the people it touches have to agree on why it exists, what it is for, what is
in and out, and roughly how it will be built. A brief is that agreement in writing. Once agreed, the design starts
from it, at the golden path.

Read `${CLAUDE_PLUGIN_ROOT}/engineering/documents/brief.md` and the README beside it in full first, every time: they
hold what a brief answers, how it is agreed, where it lives and the rules for its text. This skill is the procedure.
Read `${CLAUDE_PLUGIN_ROOT}/engineering/design/product.md`'s step 1 and "Staying at the level" for what a design's
brief settles and what it leaves to the design. Read `${CLAUDE_PLUGIN_ROOT}/engineering/discretion.md` too: what you
decide on your own, what you call out, what you ask first, and how to ask; and
`${CLAUDE_PLUGIN_ROOT}/engineering/effort.md` for how a size is judged. Keep the user posted with one short line at
each move.

## Which skill

- **This one** when the owner wants only the brief, agreed with partners or with themselves, before deciding whether
  and how to go on.
- **`/design`** or **`/design-one-shot`** when the owner wants the design: each writes the brief itself, as its first
  step, and takes one agreed here as given.
- **`/design-architecture`** when what the system is made of is the question. After a product design it needs no
  brief of its own; with the product left as it is, it writes one, or takes one agreed here.
- **`/build-in-pieces`, `/implement`, `/plan-solution`** when what to build is settled: each writes its own brief.

Say which in one line. If it is another skill's, name it and stop.

## Rules

- **Only the brief.** No golden path, commitments, behaviours, parts, stages, pieces or steps: writing them now asks
  partners to agree on what no one has worked out yet. Anything that can wait for the document waits.
- **The owner's words are the goals and the scope.** Write them down as said, in a scratch file outside the
  repository, before anything else. A cause, a goal or a number no source gives is asked for, not written.
- **Calls go to the owner, in the conversation.** Numbered, each with your recommendation first. A call left open
  goes in the brief as the default taken now, with what would reopen it.
- **It is done when the owner agrees to the text,** as brief.md's "How it is agreed" says, and it stays for as long as
  its readers need it.
- **The owner commits.** Leave the brief uncommitted unless asked. When asked, never on the default branch.

## 1. Collect

1. Save the owner's goals and scope as said: the long-term goal, the short-term one if given, the wider goals it
   serves with their links, and who must agree.
2. Read the repository's instructions and its rules for docs, and every design this one builds on or slices.
3. Find what exists today, as facts: the systems, formats and workflows in use, who and what uses them, how often.
   Look, don't guess. Delegate independent threads to explore subagents; check yourself the facts the brief rests on.

## 2. Ask the shaping calls

Say what you found in a few lines, then ask the calls whose answers change the brief, about three to five, and wait.
Always settle, unless the request or the repository already does:

1. **Where the file goes,** when brief.md's "Where it lives" and the repository's docs don't settle it.
2. **The extra sections, if any:** each with why its readers need it settled now.
3. **The scope's edges:** what's in, what waits, what's never in.
4. **The accepted risks:** the dangers the approach takes on purpose, each with your reading of why it's worth
   taking, for the owner to accept or reject.

## 3. Write

Write the brief in brief.md's shape, under the rules for the text, then do "The read before it's done" as someone
who wasn't in the conversation.

## 4. Hand off and iterate

1. **Report:** the path, the calls you made, numbered so the owner can answer by number, the assumptions you are
   least sure of, and any source still missing for a cause, goal or number. Then stop for the owner's review.
2. **Each remark** is applied through the whole brief: a changed term or number is carried everywhere it appears. A
   remark that is a question gets an answer with the text you'd write, applied only when the owner says yes.
3. **Review, when asked:** `/consilium` on the brief, giving the reviewers brief.md, the rules for the text and the
   docs it builds on, and asking also for any sentence that doesn't read on its own and anything that could wait for
   the document. Bring the merged list to the owner with your view on each, and apply only what they pick.
   The owner asking for the review is the explicit call that skill needs: it can't be started as a tool, so read
   `${CLAUDE_PLUGIN_ROOT}/skills/consilium/SKILL.md` and follow it.
4. **Agreed** is the owner's yes to the text. Say what the brief now opens the way for, and which skill takes it
   from here.
