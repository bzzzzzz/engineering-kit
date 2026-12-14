# The design as one read

The shape of a design doc a stranger reads front to back, and the edits that get it there. Read it when drafting a
design in one pass, when turning a step-by-step design into a doc for its readers, or when reviewing whether a design
reads on its own. The steps, their levels and the review rules are in [product.md](product.md); this file is only
about the written form.

## Why this shape

A design built step by step is shaped for its owner: a Constraints list, an Assumptions list, a Value section of short
lines. A reader who wasn't there meets lists before they know what the thing is or why it matters. The opening of the
doc does better as prose that tells the story in order: what exists, what's wrong with it, what this changes, why
now, what it gives. From the golden path on, the doc keeps the structure of the steps, because by then the reader
needs to look things up, not follow a story.

## The shape

In this order. An opening section (1 to 8) with nothing to say is left out. From the golden path on, a section
[product.md](product.md) requires keeps its "none, because" line.

1. **Title and intro.** One paragraph: what is designed, in a sentence a stranger understands; its effect on the
   people around it; where it sits among the larger designs it slices or builds on, each linked; and which goal or
   programme it serves, linked.
2. **Background.** What exists today that the reader needs: the systems, how they work, who uses them, and the facts
   that bound the design (sizes, owners of the code, how often things happen). The constraints the owner stated or
   the repository shows are told here as facts, not listed.
3. **The problem.** Why today isn't good enough, with one concrete example the reader can check.
4. **The goal and the scope.** The long-term goal, then what this project does towards it, and the short-term goal
   when there is one, such as unblocking a team this month or proving an approach, since it often decides what's in
   stage 1 and what waits. Then three short lists: in scope, out of scope for now (with the stage that brings each),
   and out of scope for the project. Then the accepted risks, numbered: each a danger the chosen approach takes
   knowingly, what could go wrong, why it's worth taking, and what limits it or would make us change course. A gap
   left to a later stage or out of scope is not a risk; the lists above already say it. Only the owner accepts a
   risk: one you see is proposed to them, not written in.
5. **Why now.** The wider goals that depend on this, with their numbers and links, and what this unblocks: which
   stage of what larger work it is.
6. **What it gives.** A line per kind of user, in their terms. What it isn't, in a sentence. How we'll know it worked:
   one to three measures, each with today's number or when the baseline is taken.
7. **How it's built.** The stack in a sentence. Then each departure from a larger design: what the larger design
   does, what this does instead, and why. Then what it depends on: each dependency with where and when it's checked.
8. **Concepts.** The terms the rest of the doc uses, grouped by where they come from: a group per larger design, each
   group's terms defined here in a line, and the design's own. A term used in sections 1 to 7 is also explained at its
   first use there, in a few words, so the opening never sends the reader ahead. Terms are defined here; a concept's
   states and the moves between them stay in Behaviours.
9. **From the golden path on,** the steps' sections as [product.md](product.md) gives them: the golden path,
   commitments with the core ones marked, actors, workflows, expectations, behaviours with rules and scenarios,
   interface, parts with contracts, what happens when a neighbour fails and unproven mechanisms, then stages. Add a
   section where the subject has a table worth reading on its own, such as what becomes of each thing today's system
   does.
10. **Parked,** with the line that says what it holds.

What each section of the step-by-step design becomes:

| Step-by-step | One read |
| --- | --- |
| Constraints | Background, as facts; a constraint that limits the design is said again in How it's built |
| Today | Background |
| Assumptions | How it's built, as what's checked and when; the unchecked ones are unproven mechanisms in Parts |
| Dependencies | How it's built, without owners |
| Behaviours: Concepts | Concepts, before the golden path; states and moves stay in Behaviours |
| Behaviours: Open for now | Each line restated as the default taken now, with what in use would reopen it, under the rule it relaxes or as a short list in Behaviours; never as an open question |
| Value: who and the problem | Intro, Background and The problem |
| Value: what it gives, what it isn't, measures | What it gives |
| Value: the shape of the offering | The goal and the scope, and How it's built |
| Value: accepted risks | The goal and the scope, as its accepted risks |
| Out (golden path) | The goal and the scope |
| Ideas | Stages, under Later |

## Rules for the text

1. **It reads on its own.** A reader who can open only this doc understands every section. Larger designs are
   linked, never needed: each term taken from one is defined here, and each departure says what the other design does.
   "As the levels above define", "see the other design for" and their kin are rewritten.
2. **No ownership of the work,** as [product.md](product.md)'s Parts says. The doc names roles, such as the project
   team, an author or a listener, not the teams that will do the work or own a part, and a parts table has no owner
   column. Teams and people belong in the tracker and the conversation. What exists today may say who runs it, when that
   is a fact the reader needs.
3. **No bookkeeping.** No status line, no "agreed so far", no open questions, no reviewer findings, no tracker keys,
   and no word that only the method uses. Open for now becomes the defaults taken now, as the table above says.
4. **Every cause, goal and number has a source:** the owner, the repository or a doc the text links. One that has none
   is asked for, not written, however likely it seems.
5. **Numbers stay true.** After inserting a commitment, rule, scenario or piece, renumber and fix every reference to
   it, including the dependency line under the stages.
6. **Stages say how to stop.** Each stage has the way back, and where something is removed, what is safe to remove,
   when, and what still reads it.
7. **Examples.** A rule or format that two readers could read differently gets a short worked example, chosen so the
   readings give different results: distinct names for distinct things, and the plural case where there can be more
   than one.
8. **Choices left to users say their default.** Where the design lets its users choose, such as how to group things
   or where to put them, it says what happens by default and when to choose otherwise, or that it makes no
   recommendation and why.
9. **A promise says where it stops.** A guarantee a reader could stretch, such as "published" read as "deployed",
   says what it doesn't promise and which part or system that is left to.
10. **Wrap prose to the repository's width,** and don't wrap tables.

## The read before it's done

Read the doc front to back as someone who knows the field but not this work. At each term, ask whether it was
explained before or at this point; at each link, whether the sentence still stands without opening it; at each team
name, whether it says who does the work. Then check every relative link resolves.
