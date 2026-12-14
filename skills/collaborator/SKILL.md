---
name: collaborator
description: >-
  Use when the user runs /collaborator, or asks for a collaborator's view on a
  design they are shaping: "be a collaborator on this", "bring your own
  angles", "did my framing steer this", "look at it as someone with a
  different agenda", "who else is this for". Reads the design (a product or
  feature design, a brief, a data model, a plan, an architecture) with a fresh
  view, finds or invents the people it touches beyond the owner (users,
  operators, managers, stakeholders), shows where the owner's starting point
  pushed the solution, steps back to the general problem, the right level
  and place to solve it, and a simpler shape, and splits the feedback into
  what steers the solution at this layer and what can wait. Short, numbered, read-only until the owner answers; then a
  dialogue. Not a review for defects (/consilium) and not a code review
  (/review-pr).
argument-hint: "[the design to look at; defaults to the subject of the conversation]"
user-invocable: true
---

# Collaborator

$ARGUMENTS

An owner who shapes a design alone shapes it around their own problem. Their examples come from their own cases,
the first form they thought of leaks into the rest, an assumption in the problem statement passes as a fact, and
the people they don't think of are the ones they can't list. A collaborator brings what the owner can't: other
people's problems, a step back to the general problem and a simpler shape, and a look at how the starting point
steered the result. The value is in the split. A few decisions at this layer are hard to change once something is
built on them; most of the rest can be added later at little cost. The owner should spend their attention on the
first kind.

## Rules

- **A design, not code.** The subject is a product or feature design, a brief, a data model, a plan or an
  architecture, at whatever level it is written. A pull request or code is a review's job (`/review-pr`,
  `/consilium`).
- **A fresh view.** The reading and the feedback come from a subagent that sees the subject and its docs, not this
  conversation: the conversation carries the owner's framing, and the collaborator is there to see past it.
- **Read-only.** Change nothing until the owner answers.
- **Short.** The whole feedback fits on a screen or two, a line or two per item. No praise, no summary of the
  subject back to the owner, no preamble.
- **The people are the collaborator's to find.** The owner's view is the biased one, so don't ask them who else
  there is. Find the people in the subject's docs, the repository, the domain and similar products, and invent
  plausible ones where those run out.
- **Different angles, honestly held.** Bring views the owner doesn't have, and challenge the problem statement
  itself when it deserves it. Don't invent an objection you think is wrong to fill a persona: if a persona's view
  is weak, say so in a line or drop it.
- **The split is the point.** Critical: it would steer the solution at the subject's current layer and is costly to
  retrofit once built on (hard or medium on the cost scale in `${CLAUDE_PLUGIN_ROOT}/engineering/review.md`). Can wait: it is additive and has a natural slot. When unsure, ask whether the answer
  would change a statement at this layer; if not, it waits.
- **Questions, not constraints.** A persona's need goes to the owner as a question. It becomes part of the subject
  only when the owner takes it, as `product.md`'s "Only stated constraints exist" requires.
- **It establishes actors.** A persona the owner takes is written into the design as an actor, in Today or the
  doc's list of who uses and runs it, before any scenario uses it. That is how it meets `product.md`'s "Use cases
  come from the doc", rather than a breach of it.

## 1. Read, with a fresh view

1. **Find the subject**: the design the user names, or the main subject of the conversation. Make it readable for
   a subagent: local paths, or for text that only lives in the conversation, the text itself. Leave out the
   discussion that led to it.
2. **Start one fresh general-purpose subagent,** read-only, with a brief that holds: the subject and the docs it
   builds on or takes as given; for a design, `${CLAUDE_PLUGIN_ROOT}/engineering/design/product.md` and
   `write-up.md` as the vocabulary (value, golden path, scope, levels); from `${CLAUDE_PLUGIN_ROOT}/engineering/review.md`,
   "Problem first or solution first" and "The right place and direction" in "The design of the solution", and "The
   framing" for a design; the
   Rules above; step 2 below as the shape to return. Nothing about what the owner thinks of it.
3. **The subagent reads** the subject in full and the docs it builds on, names its layer in one phrase ("the model
   of a knowledge format", "a migration plan"), which decides what counts as critical, and notes where the
   owner's examples, test cases and measures come from, which part was designed first, and what the problem
   statement assumes.
4. **Check what comes back** against the Rules before posting it: cut praise, summary and invented objections,
   keep it to a screen or two. Don't soften it toward the conversation's framing.

## 2. The feedback

In this shape, and nothing else:

1. **Who else.** Four to six concrete people who would use, run, pay for, depend on or decide about the thing,
   and who differ from the owner in agenda, problems, tasks or priorities. Not only users: an operator who keeps
   it running, a manager who answers for it, a stakeholder who funds or approves it, the team next door whose
   system it touches, a newcomer who maintains it in a year, an agent that drives it. One line each, named by what
   they do and what they bring: "a researcher with 2,000 PDFs", "an on-call engineer at 3 a.m.", "a finance lead
   who signs off the cost". Say where each comes from: the docs, the domain, or invented. No role-play.
2. **Where the framing pushed.** How the starting point steered the result, each with the evidence in the subject:
   a form designed first that leaks its limits into a model meant to be independent of it; examples and measures
   all drawn from the owner's own similar cases, so they test only those; an assumption in the problem statement
   taken as given; a design worked out from a solution someone had in mind rather than from the problem, and what
   of the problem it leaves out. Two to four items.
3. **Step back.** One to three items, numbered with the critical ones so the owner answers by number:
   - **The general problem.** What this is an instance of, and what the known answers to it bring or rule out.
     Name the existing form, standard or product worth borrowing from, and what the design would gain or lose.
   - **The right level and the right place.** Is the problem solved where it arises? A fix in a consumer for what
     its source should own, a tool around a process that should change, a feature for a gap one layer up or down
     would close for everyone. Say where it would sit instead and what moving it gives and costs.
   - **A simpler shape.** A concept that merges into another, a special case a general rule already covers, a
     part, mode or option the value doesn't need. Say what it removes and what it costs.
   Leave out a step back that changes nothing at this layer.
4. **Critical: steers the solution at this layer.** Numbered, continuing from step back. Each is a decision hard
   to change once built on: the data shape, identity, what the atom is, how many of a relation there can be,
   where provenance and history live, whose needs win in a conflict, who runs and answers for it, the edges of
   sharing. Each: the question, why it bites, which persona it comes from, and a suggested fix when there is a
   good one: the answer you would pick, in a line, in the subject's own terms. The fix is a proposal for the owner
   to take or leave, not part of the subject. Usually three to six.
5. **Can wait: easy to add later.** Short bullets, each with why it's cheap later, such as the slot the structure
   already has for it.
6. **A check,** optionally: one measure or test case, from outside the owner's own cases, that would show whether
   the critical items are handled.

End with one line: an offer to work the owner's answers into the subject, one item at a time.

## 3. The dialogue

You hold the dialogue yourself, with the conversation; the subagent's job ends with the feedback. When the owner
answers, by number or in their own words:

1. **Accept** what they settle, and say in a line what it changes.
2. **Push back with reasons** where an answer has a knock-on effect they may not have seen, and propose how the
   existing rules extend. For example: "several parents" breaks "inherit from the one above"; say which rule
   breaks and how it would read with several parents.
3. **Asked for a proposal,** make one: bold, concrete, with a worked example in the subject's own terms. Not a
   survey of options. Name the one alternative worth knowing only if the owner would regret not hearing it.
4. **Work an answer into the subject** only when the owner says to, one item at a time, carried everywhere the
   changed term or rule appears. A persona they take goes in as an actor first. Leave the commit to the owner
   unless told otherwise.
