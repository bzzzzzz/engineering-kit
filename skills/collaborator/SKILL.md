---
name: collaborator
disable-model-invocation: true
description: >-
  Use when the user runs /collaborator, or asks for a collaborator's view on a
  design they are shaping: "be a collaborator on this", "bring your own
  angles", "did my framing steer this", "look at it as someone with a
  different agenda", "who else is this for". Reads the design (a product or
  feature design, a brief, a data model, a plan, an architecture) with a fresh
  view, finds or invents the people it touches beyond the owner (users,
  operators, managers, stakeholders), shows where the owner's starting point
  pushed the solution, steps back to the general problem, the right level
  and place to solve it, and a simpler shape, and puts what those angles find
  into one ranked list, split into what steers the solution at this layer and
  what can wait. Short, numbered, read-only until the owner answers; then a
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
  plausible ones where those run out: this skill is a request to invent them, so mark each as invented and keep
  them to the feedback.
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
   `${CLAUDE_PLUGIN_ROOT}/engineering/documents/design.md` as the vocabulary (value, golden path, scope, levels), and for
   an architecture `design/architecture.md` and `documents/technical-design.md` (ground, components, runtime, migration); from `${CLAUDE_PLUGIN_ROOT}/engineering/review.md`,
   "Problem first or solution first" and "The right place and direction" in "The design of the solution", and "The
   framing" for a design; the
   Rules above; step 2 below as the shape to return. Nothing about what the owner thinks of it.
3. **The subagent reads** the subject in full and the docs it builds on, names its layer in one phrase ("the model
   of a knowledge format", "a migration plan"), which decides what counts as critical, and notes where the
   owner's examples, test cases and measures come from, which part was designed first, and what the problem
   statement assumes.
4. **Check what comes back** against the Rules before posting it: cut praise, summary and invented objections,
   keep it to a screen or two. Every angle line points to a finding or says why it changes nothing; every finding
   names its angle; no argument for a change is left only in an angle. Don't soften it toward the conversation's
   framing.

## 2. The feedback

In this shape, and nothing else. It has two parts. **The angles** show what the collaborator looked from, so the
owner sees what was tried. **The findings** are the one place where consequences go. An angle that changes a
statement at this layer becomes a finding, and the finding names the angle it came from. An angle that changes
nothing says so in its line and stops there. The argument for a change is made in its finding, never only in an
angle.

### The angles

Their items are bullets, not numbers: the numbers belong to the findings.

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
   of the problem it leaves out. Two to four items, a line each, ending with the finding it leads to ("→ 3").
3. **Step back.** All three tried, one line each, ending with the finding it leads to, or "nothing at this layer"
   and why in a few words:
   - **The general problem.** What this is an instance of, and the existing form, standard or product worth
     borrowing from.
   - **The right level and the right place.** Whether the problem is solved where it arises, or would sit better
     elsewhere: in the source rather than a consumer, in the process rather than a tool around it, a layer up or
     down where it closes the gap for everyone.
   - **A simpler shape.** A concept that merges into another, a special case a general rule already covers, a
     part, mode or option the value doesn't need.

### The findings

4. **Critical: steers the solution at this layer.** Numbered from 1, highest priority first, each rated as in
   "Rating" in `${CLAUDE_PLUGIN_ROOT}/engineering/review.md`: `P1 (high, hard)`. Each is a decision hard to change
   once built on: the data shape, identity, what the atom is, how many of a relation there can be, where provenance
   and history live, whose needs win in a conflict, who runs and answers for it, the edges of sharing. A step back
   that would reshape the design, such as borrowing a standard, moving the solution a layer or dropping a part, is
   one of these too. Each: the priority; the angle it came from, in brackets: the persona, `[framing]`,
   `[general problem]`, `[level and place]` or `[simpler shape]`; the question; why it bites, with the statement
   it would change; and a suggested fix when there is a good one: the answer you would pick, in a line, in the
   subject's own terms, with what it gives and what it costs. The fix is a proposal for the owner to take or leave,
   not part of the subject. Usually three to six.
5. **Can wait: easy to add later.** Short bullets, continuing the numbers, each with the angle it came from and
   why it's cheap later, such as the slot the structure already has for it.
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
