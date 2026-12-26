# Brief

The opening of a design: what comes before the golden path. Read it when writing one.

## The shape

In this order. A section with nothing to say is left out.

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
