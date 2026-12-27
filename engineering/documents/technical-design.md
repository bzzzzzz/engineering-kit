# Technical design

What a technical design is, also called the architecture: its shape, how much of one to write, how it is agreed,
where it lives and how it ends. Read it when writing or reviewing one, along with the
[rules for the text](README.md#rules-for-the-text). How to work one out, step by step, is in
[architecture.md](../design/architecture.md).

- **It decides** what a system is made of: its components and the job of each, what crosses between them, the
  shape of what is stored, the technologies they use and how, and how the system takes the place of what runs
  today.
- **It leaves out** what the product does for its users, which is a [product design](design.md) or the docs that
  hold it today; the order of the work, which is a [work plan](work-plan.md) written once this is agreed; and the
  inside of a component: code layout, libraries, anything that isn't costly to reverse.
- **Its reader** is the owner, who decides each level, then whoever plans the work and whoever builds a component,
  none of whom were there.
- **It takes as given** the product design and its brief, or, where the product stays as it is, its own agreed
  [brief](brief.md) and the docs that hold the behaviour.

## The shape

The sections follow the steps of [architecture.md](../design/architecture.md). A section the method requires keeps
its "none, because" line when it is empty.

1. **Title and intro.** What system is designed, in a sentence or two, and a link to what it starts from: the
   product design, or the brief.
2. **Concepts.** The terms this design adds, a line each.
3. **What it must hold.** The commitments, expectations with their numbers, rules and surfaces taken from above,
   each with a pointer to where it is written, and what is fixed. Cited, not rewritten.
4. **Ground.** What exists today, and the table of needs: what is used here, what the world offers where that was
   looked at, what the owner prefers. Every line with its source, and the date for anything found outside.
5. **Components.** The context, the table of components with the job and the kind of each, in general terms and
   with no technology named, what each is for, who owns each fact, where state lives.
6. **Contracts and data.** Each contract, the stored shapes, how each changes, trust.
7. **Runtime.** The named technology under each component's kind, with where the choice comes from and the proof
   that it may be used here and does what is expected of it, how the numbers are met, what
   happens when a neighbour fails, how it is run.
8. **Migration.** How it takes the place of what runs today, or the line saying nothing is replaced.
9. **Decisions.** Each choice that could have gone another way, with the alternative and the reason. A choice off
   the organization's usual way is here in full: what the usual way can't do, what the exception costs, and that
   the owner agreed.
10. **Unproven mechanisms.** Each one, with how and when it was or will be checked.
11. **Assumptions and dependencies,** then **Parked** and **Ideas,** as in any design.

## Ready for the work plan

A technical design is done when a work plan can be made from it without deciding anything about the system. It
answers all of these; one that is missing is a gap for the owner, not a line to make up.

1. **The components,** the job and the kind of each, and which are new, changed, temporary or removed.
2. **What each component is for:** the commitment, expectation or rule it carries, alone or with others.
3. **What crosses between them:** the contracts and the stored data.
4. **The technologies each one uses, and how:** where it runs, what it stores in, what it calls. Each with where
   the choice comes from.
5. **What exists today,** and what of it stays, changes or goes.
6. **How the old becomes the new,** where something is replaced: how they live side by side, how data and users
   move, and the way back.
7. **Which choices are costly to reverse,** and which mechanisms nobody has seen work.
8. **What is true when the whole is done,** and how that is checked.

## Ready for its readers

Checked before it is handed over, and again after remarks have moved things around, against the
[rules for the text](README.md#rules-for-the-text) and these:

1. **What is above still holds.** Nothing here changes what the product does. Where the work showed it has to, that
   went to the owner and the product design or its docs changed first.
2. **Every fact has its source,** and every technology says where its choice comes from and what proves it
   fits. A line of Ground with no source is removed or asked about.
3. **No ownership of the work.** The text names components and roles, not the teams that will build them. What
   exists today may say who runs it.
4. **The working notes are gone:** which steps are agreed, "step N" where it means the method, what was asked and
   answered.
5. **Nothing was lost on the way.** Whatever is taken out landed somewhere, or is shown to the owner with why.

## How it is agreed

What it starts from is agreed first: the product design, or the brief. Then the owner reviews after each step and
says when to go on; answering a step's questions is not that. Ground is reviewed before any choice is made on it.

## Scaling it

1. **A system, or a change across many components,** takes all six steps, each reviewed.
2. **A feature area of an existing system:** steps 1 and 2 are short, since the system's own docs say what exists
   and how it is run. The rest covers only the components and contracts it adds or changes, and cites the others.
3. **A scoped one, in one draft,** when the owner has said what is fixed, every call that shapes it can be asked
   up front, about six or fewer, and nothing it leans on is unproven. Ground is still collected and shown first.
4. **A shape that fits in one read** is not a technical design: it is the Design section of a [spec](spec.md), or
   of the track's doc.
5. **A system with one component and nothing new under it,** such as a command-line tool with no service and no
   store: a few lines at the end of the product design, naming what it is built with and why.

However short, it never skips Ground: what is used here is looked up before a technology is named.

## Where it lives

1. **While it is in progress,** `docs/dev/work/<name>-architecture.md`, beside the product design and the brief of
   the same track. It says which step was last agreed, so a fresh session continues at the next one.
2. **Once it is agreed,** what is permanent moves by [docs.md](../docs.md)'s layout and bars: the components, the
   contracts and the mechanisms worth a name to architecture.md, and the few choices that are costly to reverse to
   decisions.md, a choice off the organization's usual way among them. For a feature, nothing moves until it is
   built.
3. **The rest stays** in `work/<track>-architecture.md` until the work is done: Ground, the tables, the migration,
   the decisions that aren't permanent. The [work plan](work-plan.md) is written after it, into the track's doc,
   and points at it.
4. **It follows the level it is about,** as a [product design](design.md#where-it-lives) does: the root docs for
   the product as a whole, a subproject's own for a subproject.
5. **In a repository that tracks its work outside the repository,** it is one file in `docs/dev/work/` and never
   an item, and it names no item.

## How it ends

It changes when the work shows it wrong: the design first, agreed again, then the plan. When the work is done it
dissolves with the track's other docs: what is true of the built system is in architecture.md by then, and the
migration is over.
