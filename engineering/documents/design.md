# Design

What a design doc looks like, how much of one to write, and where it lives. Read it when writing or reviewing one.
How to work a design out, level by level, is in [product.md](../design/product.md).

## Why this shape

A design built step by step is shaped for its owner: a Constraints list, an Assumptions list, a Value section of short
lines. A reader who wasn't there meets lists before they know what the thing is or why it matters. The opening of the
doc does better as prose that tells the story in order: what exists, what's wrong with it, what this changes, why
now, what it gives. From the golden path on, the doc keeps the structure of the steps, because by then the reader
needs to look things up, not follow a story.

## The shape

The opening is in [brief.md](brief.md), sections 1 to 8. An opening section with nothing to say is left out. From the
golden path on, a section [product.md](../design/product.md) requires keeps its "none, because" line.

9. **From the golden path on,** the steps' sections as [product.md](../design/product.md) gives them: the golden path,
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

## Scaling it

1. **A product** takes all seven steps.
2. **A subproject or a subsystem, designed in full,** takes all seven too. The product's docs are the levels above
   and are given, and Value is stated against the product's pitch.
3. **A feature area or a large work item,** in a product or in one subproject: Value is one line against the pitch
   and the question or action it serves; the golden path is the feature's own; the docs of its level and above
   are given. Parts covers only the parts and contracts it adds or changes.
4. **A new surface** for an existing product, such as its first command-line client: steps 1 to 4 are mostly the
   product's own and are cited, not rewritten. Step 5 is the work, following the file for that kind of surface,
   and Parts covers only the parts and contracts the surface adds.
5. **A short design,** when what it should be is still open but the answer is small: all seven steps in one doc,
   drafted in one pass and reviewed once. It fits when all of this holds; otherwise, and when in doubt, the
   steps are reviewed one by one.
   - It can be said short without losing a detail that matters. This is a judgement, not a page count: would the
     owner, reading the whole of it once, have what they need to decide every level? A design that only gets
     short by leaving out a rule, a state or a flow someone will have to guess later is not short.
   - It is a part of an existing product, and the levels above it are written down and stay as they are.
   - It adds no actor or role, no part or contract between parts, at most a concept or two, and no choice that
     would pass the bar for a decision entry.
   - The owner's calls are few, about three, and none of them changes the answer to another.

   The sections keep their order and their levels, each taking the ones above it as given, and each is as long as it has
   something to say: Value in a line, the path, only the flows that change and their expectations, the rules with three
   to five scenarios, only the screens or commands touched, Parts in a line citing the parts it touches, then the
   pieces. Expectations are given only where the
   change moves one or adds one. If the draft outgrows the conditions, stop at the section where it did, have the
   sections above it reviewed, and go on step by step from there.
6. **A scoped project,** when the owner has already said what it's for and what's in and out, and wants the whole
   design at once: a project, or a slice of a larger design whose docs are written down, with a stage 1 of about ten
   pieces or fewer. It may add parts, contracts and actors. It is drafted in one pass in the shape of
   [brief.md](brief.md) and this file, with the owner's few shaping calls asked first, then shaped by the owner's remarks. If
   what it's for turns out to be open, or stage 1 outgrows about ten pieces, stop and go step by step.
7. **Nothing to design,** when what it should do is settled and only how to build it is open: no design.

## Where it lives

1. **While the design is in progress,** one doc in `docs/dev/work/`, the track's doc, with a line in the tracker: its
   opening with the constraints, which step was last agreed, a section per step, and the Parked list. A fresh session
   reads it and continues at the next step.
2. **Once the stages are agreed,** what is permanent moves by [docs.md](../docs.md)'s layout, and only what passes its
   bars: the pitch, the core commitments and the core expectations to product.md; the users, the job of each
   interface, the core flows and what holds across interfaces to ux.md; the concepts and rules and the parts with
   their contracts to architecture.md; the few choices that are costly to reverse to decisions.md. For a feature, only
   the core commitments and expectations move now; the rest stays in the track's doc until it's built.
3. **The stages become the track's progress:** stage 1's pieces as its Progress list, stage 2 as the line under
   it. The tracker's line says which stage the track is at.
4. **The design becomes the track's design doc,** `work/<track>-design.md`, beside a short track's doc that holds
   what it is and the Progress list ([docs.md](../docs.md#worktrackmd)). It keeps the working material: the
   commitments that aren't core, the choices, the inventory with its ratings, the wireframes, the scenarios, the
   Parked list and Ideas. Each core commitment and expectation that moved keeps its number and a one-line title
   beside the pointer to product.md, so the design still reads, and never a full copy, which would drift. Both
   files dissolve when the last piece is built, like any doc there. A design short
   enough to read under its progress stays in the track's doc.
5. **Everything above happens at the level the design is about**
   ([docs.md](../docs.md#more-than-one-subproject)). A design of the product as a whole uses the root `docs/dev/`.
   A design of one subproject, or of a feature inside it, uses `docs/<subproject>/dev/`: its `work/` while in
   progress, its own product.md, ux.md, architecture.md and decisions.md afterwards, each created only when the
   subproject has something of its own to put there, and what every subproject shares goes to the root docs. A
   subsystem that is a component of one product has no folders of its own: its design ends as an area in
   product.md, sections of architecture.md and what passes ux.md's bar. Work that crosses subprojects lives at
   the root.
6. **In a repository that tracks its work outside the repository**
   ([docs.md](../docs.md#work-tracked-outside-the-repository)), the design itself gets no item: it is interactive
   work with the owner, and the doc, one file in `docs/dev/work/`, says which step was last agreed. Once the
   stages are agreed, stage 1's pieces may become items, each with what done means and the piece it waits for,
   and so may stage 2 and each Idea, but only the ones the owner confirms when asked. The doc keeps the design
   without them. It never names an item or says where the plans are: it has to read the same for someone who
   can't open the tracker.
