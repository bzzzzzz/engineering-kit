---
name: design-finalize
description: >-
  Use when the user runs /design-finalize, or asks to put a design doc into
  its final shape for readers: "finalize the design", "make the design read
  on its own", "turn the value and constraints into prose", "clean up the
  design before review". Rewrites everything before the golden path (the
  constraints, today, assumptions and dependencies, the value) as one
  free-text opening: background, the problem, the goal and the scope, why
  now, what it gives, how it's built and the concepts, in the shape of
  engineering/design/write-up.md. Then edits the rest so the doc reads on its
  own, names no team as owning the work, and keeps its numbers true. Loses
  nothing, and leaves the commit to the owner unless told otherwise. To
  write a new opening in this shape from the start: /design-brief.
argument-hint: "<path to the design doc>"
user-invocable: true
---

# Finalize a design

$ARGUMENTS

A design worked out step by step is written for its owner: lists of constraints and assumptions, a Value section of
short lines, terms borrowed from larger designs. This skill rewrites it for the reader who wasn't there, without
changing what it decides.

Read `${CLAUDE_PLUGIN_ROOT}/engineering/design/write-up.md` in full first, every time, then
`${CLAUDE_PLUGIN_ROOT}/engineering/design/product.md` for what each section of the steps holds.

## Rules

- **The decisions don't change.** Every commitment, rule, choice, stage and piece keeps its meaning. Wording,
  order and place change. If the rewrite shows a contradiction or a gap, bring it to the owner; don't fix it in
  passing.
- **Nothing is lost.** Every item of the Constraints, Today, Assumptions and dependencies, Value and Out lands
  somewhere, by write-up.md's table, or is shown to the owner as dropped, with why.
- **No new facts.** The opening is told from what the doc, the docs it builds on and the repository say. A cause, a
  goal or a number the doc doesn't have is asked for, not written.
- **The owner commits.** Leave the changes uncommitted for the owner to read, unless they asked for a commit.

## 1. Read

1. The design doc in full, and every doc it links as a level above or a design it slices.
2. The repository's rules for its docs, such as what a `work/` doc may hold.
3. Whatever the owner pointed at for goals: a programme, a planning doc, a priority list. Read what it says the work is
   for, with its numbers.

## 2. Map

List, for yourself, each item before the golden path, and the Concepts and Open for now of Behaviours, and the
section of the one-read shape each goes to. A doc already in that shape has nothing to map: go to step 4. Find each
term the doc uses that it doesn't define, each mention of a team as doing or owning the work, each status or
bookkeeping line, and each place that sends the reader to another design to understand a sentence.

## 3. Rewrite the opening

Write sections 1 to 8 of write-up.md's shape in prose, in its order: the intro with its links to the larger designs
and to the goal it serves, Background, The problem, The goal and the scope, Why now, What it gives with its measures,
How it's built with each departure and dependency, and Concepts just before the golden path. The risks the doc
accepts, wherever they sit, go to The goal and the scope as its numbered accepted risks; a gap left to a later stage
is a scope line, not a risk. Explain each term at its first use in the opening, in a few words. Remove the old
sections once their content has landed.

## 4. Edit the rest

From the golden path on, keep the structure and apply write-up.md's rules for the text: define or explain what's
borrowed, replace teams that do or own the work with roles and drop owner columns, remove bookkeeping, renumber and
fix references, restate each Open for now line as the default taken now, and wrap prose to the repository's width. A
stage that lacks its way back, or a removal that doesn't say what's safe to remove and when, is a gap: report it in
step 5, don't fill it.

## 5. Check and hand off

1. Read it as a stranger, as write-up.md says, and check every relative link.
2. Check the map: every item placed.
3. Report: the path, what moved where in a few lines, anything shown as dropped with why, and the contradictions or
   gaps found, numbered, for the owner to answer. Then stop for the owner's review.
