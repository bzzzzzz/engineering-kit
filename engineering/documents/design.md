# Product design

What a product design is, its shape, how much of one to write, how it is agreed, where it lives and how it ends.
Read it when writing or reviewing one, along with the [rules for the text](README.md#rules-for-the-text). How to
work a design out, level by level, is in [product.md](../design/product.md). What the system is made of is a
document of its own, the [technical design](technical-design.md), written after this one or, where the product
stays as it is, without it.

- **It decides** what something should be for its users, one level at a time: the path that delivers the value,
  the flows, the rules and the interface.
- **It leaves out** what the system is made of: components, contracts, schemas, endpoints and technologies, which
  are the [technical design](technical-design.md). It also leaves out the order of the work, which is a
  [work plan](work-plan.md), and how the code is written.
- **Its reader** is the owner, who decides each level, then whoever designs and builds the system, who wasn't
  there.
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
   Interface; and What the system must hold, the list a technical design works from. Add
   a section where the subject has a table worth reading on its own, such as what becomes of each thing today's system
   does.
5. **Parked,** with a line that says what it holds.
6. **Ideas.**

## Ready for its readers

A design is worked out with the owner, and read later by people who weren't there. Before it is handed over, and
again after remarks have moved things around, check it against the [rules for the text](README.md#rules-for-the-text)
and these. The decisions don't change here: a contradiction or a gap this turns up goes to the owner.

1. **The brief still holds.** Its scope, terms, measures, risks and dependencies agree with what the later steps
   decided.
2. **No ownership of the work.** The text names roles, not the teams that will do the work. What exists today may say who
   runs it.
3. **Open for now is restated** as the defaults taken now, each with what in use would reopen it, under the rule it
   relaxes or as a short list in Behaviours. Never as an open question.
4. **Choices left to users say their default,** and when to choose otherwise, or that there is no recommendation and
   why.
5. **It says enough to design the system from.** Its closing section lists every commitment, expectation, rule
   and surface, the people and systems it touches, and what it leans on that nobody has seen work. One that is
   missing is a gap for the owner, not a line to make up.
6. **The working notes are gone:** the line saying which steps are agreed, "step N" where it means the method, what
   was asked and answered.
7. **Nothing was lost on the way.** Whatever is taken out landed somewhere, or is shown to the owner with why.

## How it is agreed

The brief first, as [brief.md](brief.md) says. Then the owner reviews after each step and says when to go on;
answering a step's questions is not that. A short or a scoped design is reviewed once, as a whole, after its brief.

## Scaling it

Every size starts from an agreed brief. What changes is how much comes after it and how it is reviewed.

1. **A product** takes all five steps. A technical design is sized on its own
   ([technical-design.md](technical-design.md#scaling-it)).
2. **A subproject or a subsystem, designed in full,** takes all five too. The product's docs are the levels above
   and are given, and the brief states the value against the product's pitch.
3. **A feature area or a large work item,** in a product or in one subproject: the brief states the value in a line
   against the pitch and the question or action it serves; the golden path is the feature's own; the docs of its level
   and above are given. A technical design after it, when it needs one, covers only the components and contracts
   it adds or changes.
4. **A new surface** for an existing product, such as its first command-line client: steps 1 to 4 are mostly the
   product's own and are cited, not rewritten. Step 5 is the work, following the file for that kind of surface.
5. **A short design,** when what it should be is still open but the answer is small: the brief is agreed first, then
   the other four steps are drafted in one pass and reviewed once. It fits when all of this holds; otherwise, and
   when in doubt, the steps are reviewed one by one.
   - It can be said short without losing a detail that matters. This is a judgement, not a page count: would the
     owner, reading the whole of it once, have what they need to decide every level? A design that only gets
     short by leaving out a rule, a state or a flow someone will have to guess later is not short.
   - It is a part of an existing product, and the levels above it are written down and stay as they are.
   - It adds no actor or role, no component or contract between components, at most a concept or two, and no
     choice that would pass the bar for a decision entry.
   - The owner's calls are few, about three, and none of them changes the answer to another.

   The sections keep their order and their levels, each taking the ones above it as given, and each is as long as
   it has something to say: the path, only the flows that change and their expectations, the rules with three to
   five scenarios, only the screens or commands touched, and the closing section in a line naming the components
   it touches. Expectations are given only where the change moves one or adds one. If the draft outgrows the
   conditions, stop at the section where it did, have the sections above it reviewed, and go on step by step from
   there.
6. **A scoped project,** when the owner has already said what it's for and what's in and out, and wants the whole
   design at once: a project, or a slice of a larger design whose docs are written down. It may add actors,
   concepts and surfaces. It fits when both of these hold:
   - Every call that shapes the design can be asked in the brief. There are about six or fewer, and none of them
     waits on something a lower level has to work out first.
   - Nothing the design leans on is unproven. A mechanism that needs a spike can change the shape after the draft
     is written.

   The brief is agreed first, with those calls, then the rest is drafted in one pass and shaped by the owner's
   remarks. If what it's for turns out to be open, or a call turns up whose answer would change a section already
   written, stop there, have the sections above it reviewed, and go on step by step.
7. **Nothing to design,** when what it should do is settled and the shape of the change fits in one read: no
   design. That is a [spec](spec.md).

## Where it lives

1. **While the design is in progress,** two files in `docs/dev/work/`, with a line in the tracker: the brief,
   `<name>-brief.md`, and, once that is agreed, the design, `<name>.md`, which says which step was last agreed and
   has a section per step and the Parked list. A fresh session reads both and continues at the next step.
2. **Once the design is agreed,** what is permanent moves by [docs.md](../docs.md)'s layout, and only what passes its
   bars: the pitch, the core commitments and the core expectations to product.md; the users, the job of each
   interface, the core flows and what holds across interfaces to ux.md; the concepts and rules to
   architecture.md; the few choices that are costly to reverse to decisions.md. For a feature, only
   the core commitments and expectations move now; the rest stays in the track's doc until it's built.
3. **The order of the work is not in the design.** It is the track's [work plan](work-plan.md), written after the
   design is agreed, into the track's doc. The tracker's line says the track is designed, and then which stage it
   is at.
4. **The design becomes the track's design doc,** `work/<track>-design.md`, beside a short track's doc that holds
   what it is and, once it is written, the work plan ([docs.md](../docs.md#worktrackmd)). It keeps the working material: the
   commitments that aren't core, the decisions, the inventory with its ratings, the wireframes, the scenarios, the
   Parked list and Ideas. Each core commitment and expectation that moved keeps its number and a one-line title
   beside the pointer to product.md, so the design still reads, and never a full copy, which would drift. The brief
   stays beside them as it is, and the track's doc links to it for what the work is and why. All of them dissolve
   when the work is done, like any doc there. A design short enough to read under the plan stays in the track's
   doc, as its Design section.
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
   design is agreed, each Idea may become an item, but only the ones the owner confirms when asked. The work items
   come later, with the work plan. The doc keeps the design
   without them. It never names an item or says where the plans are: it has to read the same for someone who
   can't open the tracker.
