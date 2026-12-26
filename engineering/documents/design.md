# Design

What a design is, its shape, how much of one to write, how it is agreed, where it lives and how it ends. Read it when
writing or reviewing one, along with the [rules for the text](README.md#rules-for-the-text). How to work a design
out, level by level, is in [product.md](../design/product.md).

- **It decides** what something should be, one level at a time. A product design decides what it does for its users:
  the path that delivers the value, the flows, the rules, the interface, the parts and the order of the work. A
  technical design decides the shape of a system: its rules, its parts and the order of the work.
- **It leaves out** how the code is written: code layout, libraries and the inside of a part, unless a constraint
  fixes them. A product design also leaves out schemas and endpoints; in a technical design they are often the
  subject.
- **Its reader** is the owner, who decides each level, then whoever builds it, who wasn't there.
- **It takes as given** its agreed [brief](brief.md), which is step 1 of the method, and the docs of the levels above.

## The shape

The brief tells the story. The design is where the reader looks things up, so it keeps the structure of the steps. A
section [product.md](../design/product.md) requires keeps its "none, because" line when it is empty.

1. **Title and intro.** What is designed, in a sentence or two, and a link to the brief as the place to start.
2. **Concepts.** The terms the design adds to the ones the brief defines, a line each. States and the moves between
   them stay in Behaviours.
3. **Assumptions and dependencies** met since the brief was agreed. One that changes an answer in the brief goes there
   first.
4. **The steps' sections** as [product.md](../design/product.md) gives them: Golden path, with the commitments, the
   core ones marked, and the actors; Workflows, with the expectations; Behaviours, with the rules and scenarios;
   Interface; Parts, with the contracts, what happens when a neighbour fails and the unproven mechanisms; Stages. Add
   a section where the subject has a table worth reading on its own, such as what becomes of each thing today's system
   does.
5. **Parked,** with a line that says what it holds.
6. **Ideas.**

## A technical design

For work whose product behaviour is settled or untouched, and whose shape still has to be decided with care: a new
storage layer, a change of architecture, a split of one service into two. It is a design, not a [spec](spec.md),
when the shape needs a review per level, or sets things that are costly to reverse across many parts. A shape that
fits in one read is a spec's Design section.

It uses the same method with fewer levels, each still reviewed on its own:

1. **The brief,** which says what product behaviour stays as it is, citing the docs that hold it, and the
   expectations the work must keep or move, with their numbers.
2. **Behaviours:** the concepts, the rules and invariants the system must hold, the scenarios walked through them,
   and the decisions, each with its alternative.
3. **Parts,** in full: the parts and the job of each, who owns each fact, the contracts, where state lives, trust,
   what happens when a neighbour fails, and the unproven mechanisms. Here the data's shape, a stored format or an
   interface that others build on is in level, since it is what is costly to reverse.
4. **Stages,** in full, with the switch-over from what exists today and the way back.

Golden path, Workflows and Interface are left out, each with a line saying what stays as it is. If working it out
shows that what users see has to change, that part is a product design: stop and say so.

## Ready for its readers

A design is worked out with the owner, and read later by people who weren't there. Before it is handed over, and
again after remarks have moved things around, check it against the [rules for the text](README.md#rules-for-the-text)
and these. The decisions don't change here: a contradiction or a gap this turns up goes to the owner.

1. **The brief still holds.** Its scope, terms, measures, risks and dependencies agree with what the later steps
   decided.
2. **No ownership of the work.** The text names roles, not the teams that will do the work or own a part, and a parts
   table has no owner column. What exists today may say who runs it.
3. **Open for now is restated** as the defaults taken now, each with what in use would reopen it, under the rule it
   relaxes or as a short list in Behaviours. Never as an open question.
4. **Choices left to users say their default,** and when to choose otherwise, or that there is no recommendation and
   why.
5. **Stages say how to stop.** Each has its way back. Where something is removed: what is safe to remove, when, and
   what still reads it. One that is missing is a gap for the owner, not a line to make up.
6. **The working notes are gone:** the line saying which steps are agreed, "step N" where it means the method, what
   was asked and answered.
7. **Nothing was lost on the way.** Whatever is taken out landed somewhere, or is shown to the owner with why.

## How it is agreed

The brief first, as [brief.md](brief.md) says. Then the owner reviews after each step and says when to go on;
answering a step's questions is not that. A short or a scoped design is reviewed once, as a whole, after its brief.

## Scaling it

Every size starts from an agreed brief. What changes is how much comes after it and how it is reviewed.

1. **A product** takes all seven steps. Points 1 to 6 are about a product design; a technical design is sized by the
   same tests, on the levels it has.
2. **A subproject or a subsystem, designed in full,** takes all seven too. The product's docs are the levels above
   and are given, and the brief states the value against the product's pitch.
3. **A feature area or a large work item,** in a product or in one subproject: the brief states the value in a line
   against the pitch and the question or action it serves; the golden path is the feature's own; the docs of its level
   and above are given. Parts covers only the parts and contracts it adds or changes.
4. **A new surface** for an existing product, such as its first command-line client: steps 1 to 4 are mostly the
   product's own and are cited, not rewritten. Step 5 is the work, following the file for that kind of surface,
   and Parts covers only the parts and contracts the surface adds.
5. **A short design,** when what it should be is still open but the answer is small: the brief is agreed first, then
   the other six steps are drafted in one pass and reviewed once. It fits when all of this holds; otherwise, and
   when in doubt, the steps are reviewed one by one.
   - It can be said short without losing a detail that matters. This is a judgement, not a page count: would the
     owner, reading the whole of it once, have what they need to decide every level? A design that only gets
     short by leaving out a rule, a state or a flow someone will have to guess later is not short.
   - It is a part of an existing product, and the levels above it are written down and stay as they are.
   - It adds no actor or role, no part or contract between parts, at most a concept or two, and no choice that
     would pass the bar for a decision entry.
   - The owner's calls are few, about three, and none of them changes the answer to another.

   The sections keep their order and their levels, each taking the ones above it as given, and each is as long as
   it has something to say: the path, only the flows that change and their expectations, the rules with three to
   five scenarios, only the screens or commands touched, Parts in a line citing the parts it touches, then the
   pieces. Expectations are given only where the change moves one or adds one. If the draft outgrows the
   conditions, stop at the section where it did, have the sections above it reviewed, and go on step by step from
   there.
6. **A scoped project,** when the owner has already said what it's for and what's in and out, and wants the whole
   design at once: a project, or a slice of a larger design whose docs are written down, with a stage 1 of about ten
   pieces or fewer. It may add parts, contracts and actors. The brief is agreed first, with the owner's few shaping
   calls, then the rest is drafted in one pass and shaped by the owner's remarks. If what it's for turns out to be
   open, or stage 1 outgrows about ten pieces, stop and go step by step.
7. **Nothing to design,** when what it should do is settled and the shape of the change fits in one read: no
   design. That is a [spec](spec.md).

## Where it lives

1. **While the design is in progress,** two files in `docs/dev/work/`, with a line in the tracker: the brief,
   `<name>-brief.md`, and, once that is agreed, the design, `<name>.md`, which says which step was last agreed and
   has a section per step and the Parked list. A fresh session reads both and continues at the next step.
2. **Once the stages are agreed,** what is permanent moves by [docs.md](../docs.md)'s layout, and only what passes its
   bars: the pitch, the core commitments and the core expectations to product.md; the users, the job of each
   interface, the core flows and what holds across interfaces to ux.md; the concepts and rules and the parts with
   their contracts to architecture.md; the few choices that are costly to reverse to decisions.md. For a feature, only
   the core commitments and expectations move now; the rest stays in the track's doc until it's built.
3. **The stages become the track's progress:** stage 1's pieces as its Progress list, stage 2 as the line under
   it. The tracker's line says which stage the track is at.
4. **The design becomes the track's design doc,** `work/<track>-design.md`, beside a short track's doc that holds
   what it is and the Progress list ([docs.md](../docs.md#worktrackmd)). It keeps the working material: the
   commitments that aren't core, the decisions, the inventory with its ratings, the wireframes, the scenarios, the
   Parked list and Ideas. Each core commitment and expectation that moved keeps its number and a one-line title
   beside the pointer to product.md, so the design still reads, and never a full copy, which would drift. The brief
   stays beside them as it is, and the track's doc links to it for what the work is and why. All of them dissolve
   when the last piece is built, like any doc there. A design short enough to read under its progress stays in the
   track's doc.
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
   work with the owner, and the design, one file in `docs/dev/work/` beside its brief, says which step was last
   agreed. Once the
   stages are agreed, stage 1's pieces may become items, each with what done means and the piece it waits for,
   and so may stage 2 and each Idea, but only the ones the owner confirms when asked. The doc keeps the design
   without them. It never names an item or says where the plans are: it has to read the same for someone who
   can't open the tracker.
