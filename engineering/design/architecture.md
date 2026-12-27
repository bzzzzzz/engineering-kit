# Designing the architecture

How to work out a technical design, also called the architecture: what a system is made of, what crosses between
its components, which technologies they use and how, and how it takes the place of what runs today. Six steps, each
deciding one level, with a review by the owner between them. Read it when what the system does is settled and what
it is made of is open: after a [product design](product.md), or for a change of shape with the product left as it
is. What the document looks like, how much of one to write and where it lives is in
[documents/technical-design.md](../documents/technical-design.md). The order of the work is not part of it: that is
a work plan, made from this design once it is agreed ([planning-work.md](../planning-work.md)).

## What it is for

1. **It says how the system does what was promised.** A product design ends with what the system must hold: the
   commitments, the expected numbers, the rules, the surfaces. The technical design names the components that hold
   them. A component nobody can connect to one of those has no reason to be there, and a promise with no component
   has no home.
2. **It is built on facts.** A system lives in a place: a codebase, a team, an organization with its own platforms,
   habits and rules. A design that ignores them is wrong however good it looks alone. Proposing MySQL where every
   service runs on Postgres is a mistake: nobody runs it, backs it up or is paged for it, and the design has added
   all of that without saying so.
3. **It is whole before the work is planned.** The work plan is made of the components, so every one of them, each
   contract and each technology is decided here, and none is left for whoever builds it.
4. **It decides what is costly to reverse, and stops there.** The data's shape, a stored format, an interface
   others build on, where something runs. The inside of a component stays with whoever builds it.

## The steps

Each step decides one level, takes the levels above as given, and leaves the levels below open.

| Step | Decides | Not here (below) |
| --- | --- | --- |
| 1. What is given | What the system must hold, what stays as it is, what is fixed | Components, technologies |
| 2. Ground | The facts the design stands on: what exists today, how things are built and run here, what the world offers for what is new here, what the owner prefers | Any choice |
| 3. Components | The system and what is around it, the components, the job and the kind of each (a web service, a stream processor on a message queue, a store of documents), what each is for, which owns each fact, where state lives | Schemas, the named technology under a kind, how a component works inside |
| 4. Contracts and data | What crosses between components, the shape of what is stored, how each changes without breaking a reader, who may write what | Code layout, the inside of a component |
| 5. Runtime | The named technology under each component's kind, and how it is used: where it runs, what it stores in, what it calls, what happens when a neighbour fails, how it is run | Libraries inside a component, configuration values |
| 6. Migration | How the system takes the place of what runs today: how the two live side by side, how the data and the users move, the way back, what is removed | The order of the work, dates |

The owner reviews after each step. The rules for [staying at the level](product.md#staying-at-the-level) and for
[reviewing a step](product.md#reviewing-a-step) are the product design's, and bind here with this table in place
of that one.

### 1. What is given

A technical design decides nothing about what the product does. It starts from where that is written.

1. **After a product design:** that design and its brief are given. Its closing section, what the system must
   hold, is the list to work from: the commitments, the expectations with their numbers, the rules and invariants,
   the surfaces, the people and systems it touches. No new brief is written.
2. **With the product left as it is,** such as a new storage layer or one service split in two: a
   [brief](../documents/brief.md), agreed first. It says what product behaviour stays, citing the docs that hold
   it, the expectations the work must keep or move, with their numbers, and why the shape has to change.
3. **Either way, what is fixed is stated,** by the owner or found: a platform that must be used, a deadline, a
   system that must not change, a budget. Nothing else is a constraint.
4. **If working it out shows that what users see has to change,** that is a product decision. Stop and say so; it
   goes back to the product design or to the owner.

### 2. Ground

The facts, collected before anything is chosen. Nothing in this step is a decision, and everything in it has a
source. [discretion.md](../discretion.md#facts) says what counts as found; a line with no source is asked for, not
written.

1. **What exists today.** Each component, store, job and interface of the present system that the design touches:
   what it does, who and what uses it, how much, and what reads its outputs. Found by reading the code, the
   configuration and the running system, not by recalling it. What a system does without anyone calling it out
   counts: every trigger and mode it handles, and every check, report or neighbour that depends on it.
2. **How it is done here.** For every need the design will have, how this organization, this team and this
   codebase already meet it: where services run and how one is added, what stores data, how services talk, how
   identity and secrets are handled, how something is deployed, observed and paged for, what must be reviewed or
   approved, and what is forbidden. The sources, in order of weight: a written standard or platform guide; what
   the neighbouring services really do, read from their repositories; the people who run the platform. Where the
   written standard and the practice differ, both are written down.
3. **What the world offers,** for a need that nothing here meets. Researched now, not recalled: the current
   documentation of each candidate, how others who had this problem solved it and what they said afterwards, how
   mature each is and who maintains it. Each finding has its source and its date. For a project with no
   organization around it, [stack.md](../stack.md) is the starting point, with the same research for what it
   doesn't cover.
4. **Both, where the way here is in doubt.** When the organization has a way and there is a reason to think it
   won't carry this work, such as a known limit, a platform being retired or a scale it was never used at, write
   down the way here, the evidence of the doubt and what the world does instead. The owner chooses in step 5.
5. **What the owner prefers.** Ask, once, with what was found: which of these are fixed for them, which they lean
   towards and why, and what they have had trouble with. A preference is written as theirs. Where it goes against
   the way here, say so in the same breath, with what that costs.
6. **The result is a table,** a row per need: what is used here, with the source; what the world offers, when
   that was looked at; the owner's preference, if any. No column says what the design takes. That is step 5.

Ground is reviewed like any step. The owner corrects what was found wrong and adds what couldn't be found, such as
a plan to retire a platform that no document mentions yet. A need found later goes back into this table before it
is chosen for.

### 3. Components

What the system is made of, at the level of responsibilities. A system that is one command-line tool with no
service and no store of its own says so in a few lines and goes to step 5.

1. **Context:** the system as one box, the people and systems around it, and what crosses the boundary each way:
   what it reads, what it writes, what it is told and what it tells. Every surface the product has is a crossing.
   A diagram, then a line per crossing.
2. **Components,** each with its one job, its kind, and whether it is new, changed or kept as it is. A table:
   component, job, kind, new or changed.

   **The kind** is what the component is in general terms, and the class of thing it needs under it: a
   persistent storage layer over a non-relational database, a stream processor on a message queue, a persistent
   worker, a web service that serves a browser app. It says what is expected of the technology: that the data
   outlives a restart, that events arrive in order, that work survives a crash. It names no product, language or
   framework. Those are step 5, and two designs with the same components may run on different ones. A kind is
   still a choice that shapes the system, a queue or a call, a relational store or not, so one that could have
   gone another way is a decision of this step, with its alternative. A kind that the table of step 2 has no row
   for is a new need: add the row, and find what is used here for it, before step 5.

   The design says what each does, not which team builds or runs it; one that exists today may
   name who runs it, as a fact. A component that exists only for the migration is listed too, marked as temporary.
3. **What each is for:** a table with a row for each commitment, expectation and rule of step 1, and the component
   or components that carry it. Every row has a component, and every component is in a row. A rule two components
   both enforce has one that holds it, and the other reads.
4. **Who owns each fact:** for each stored concept, the one component that writes it, the ones that read it, and
   how fresh their copy is. A fact two components write is a contradiction, not a detail.
5. **Where state lives between steps** of any flow that spans components or takes longer than one request: which
   component holds it, and what is lost if that component restarts.
6. **Decisions** at this level: one component or two, a store or none, with the alternative and the reason.

The components follow [Parts and flow](../principles.md#parts-and-flow). The fewest that do the job: a component
is split off when it has a job of its own, a different owner of its facts or a different way to fail, and not
because a diagram looks better with more boxes.

### 4. Contracts and data

What crosses between two components, or between a component and a neighbour. This is what lets the components be
built apart, and what is hardest to change once others build on it.

1. **Each contract,** named by what it carries (a call, an event, a file, a check result): which side is upstream,
   what it promises, and what the other side may rely on. A contract defined elsewhere is cited, not redrawn.
2. **The shape of it,** where it is costly to reverse: the fields that matter, their meaning and their units,
   what identifies a thing, what order and repeats a reader must expect. Not every field of every message.
3. **How it changes without breaking the other side:** its version, and what a reader does with one it doesn't
   know.
4. **Stored data:** for each fact of step 3, the shape that outlives a release, what identifies a record, what is
   kept and for how long, and how the shape changes later with data already there.
5. **Trust:** the identity each component acts as, what it may write and where, and the credentials it holds. Two
   questions, answered for every write that reaches another team or another person's code: whose code runs, with
   whose credentials? Who may write an input that others then act on, and what stops anyone else?
6. **Decisions:** push or pull, a call or an event, one store or two, with the alternative and the reason.

A contract is never left open or parked. The contracts follow the same
[Parts and flow](../principles.md#parts-and-flow): what a component needs arrives as an input, what it makes leaves
as an output, and the flow goes one way, from one driver.

### 5. Runtime

The technology under each component and how it is used. This is where the table of step 2 is turned into choices,
and every choice comes with proof that it can be used here, for this.

**Look again before choosing.** Step 2 was collected before the components had kinds. Now that they do, go back
to the sources for each kind and each candidate: what this organization runs for that kind and who runs it, what
its rules and guides say about using it, how the neighbouring services use it, and the candidate's own current
documentation. What is found goes into the table of step 2 first. Nothing is chosen from memory.

1. **For each component, its kind becomes named technology:** what it is written in, where it runs, what it
   stores in, what it calls and through what, and how it is built and deployed. A table, with one more column:
   where the choice comes from. Where step 3 said "a persistent storage layer over a non-relational database, a
   stream processor on a message queue, a persistent worker, a web service", this step says: a thin Rust service
   over MongoDB; a consumer on the Kafka cluster the organization runs; Celery workers; a Java service that also
   serves the static React app. A choice that doesn't fit the kind, or that makes two components one, changes
   step 3 first.
2. **Choose in this order,** and stop at the first that does the job:
   1. what the owner fixed;
   2. what this system already uses;
   3. what the organization uses and runs for others;
   4. something new here, chosen from the research of step 2.

   The owner's stated preference is weighed at every rung, and decides between two that both do the job.
3. **Every choice names its source:** "the organization's standard, <link>", "already used by <component>", "the
   owner's choice", or "new here", with what was compared.
4. **A choice off the way here is a decision of the owner's,** never made in passing. It is written with: what
   the usual way can't do for this work, shown by a fact and not by taste; what being the exception costs, such as
   who runs it, who is paged, what review it needs and who else knows it; and the owner's yes. Without all
   three, the usual way is taken. "It is better" is not a reason: a technology nobody here runs has to be much
   better at something this design needs.
5. **Every choice is proven, in the doc,** by facts a reader can open. For each technology:
   - **It may be used here:** the organization's rule, standard or approved list that allows it, or the service
     that already runs on it. Where a review or an approval is required before use, which one.
   - **It is available here:** who runs it or how one gets it, in this environment and region.
   - **It does what the kind expects:** the documentation, with the version, for each thing step 3 expected of
     it, such as durability, ordering or surviving a crash, and for each number of step 1 that rests on it.
   - **It fits what is fixed:** the constraints of step 1, the rules that apply to this system's data, its
     licence, and the technologies of the components it talks to.
   - **It is used the way it is meant to be:** the practice the organization, or its maker, recommends for this
     use, and where the design departs from it and why.

   "Widely used" and "should work" are not proof. A line that can't be proven is not chosen: it gets a spike, a
   question to whoever runs the platform or to the owner, or another candidate. One still unproven when the
   step is reviewed is listed under unproven mechanisms, with what changes if the answer is no.
6. **A choice new to everyone here** also says who else runs it at this scale, what they said about it, and what
   the spike showed if one was needed.
7. **How the numbers are met:** for each expectation of step 1, what in the design meets it, and how that will be
   measured.
8. **When a neighbour fails:** for each system the components depend on, what happens while it is down or slow,
   whether this system fails open or closed there and why, and how it catches up after.
9. **How it is run:** what is watched, what tells someone it is broken, how a bad release is taken back, what is
   backed up. In the terms this organization already uses for its services.

What each of these takes to obtain, such as a quota, an account or an approval, is found out by the work plan
([planning-work.md](../planning-work.md#in-the-reality-of-those-who-build-it)). The design names what is needed,
and where step 2 already found that one of them is slow or hard to get here, it says so.

### 6. Migration

When the system replaces or changes something that runs today, the design says how one becomes the other. A
design that only describes the end has left out its hardest part, and the answer often changes the components:
something that copies data across, or reads from both.

A design that replaces nothing says so in a line: "nothing runs today that this replaces".

1. **What becomes of each thing that exists:** for every line of step 2's "what exists today", whether it stays,
   changes or goes, and what happens to those who use it.
2. **How the two live side by side:** which one is the truth for each fact while both run, what keeps them in
   agreement, and for how long that state can last.
3. **How the data moves:** copied once, written to both, or filled in behind; what can be lost or doubled on the
   way, and how that is found.
4. **How the users and callers move:** all at once, a group at a time, or caller by caller; who has to change
   something on their side, and what they see meanwhile.
5. **The way back,** and the point after which there is none: what is true once it is passed, and what has to be
   proven before it.
6. **What is removed, and what shows it is safe:** how it is known that nothing reads the old thing any more.
7. **What the migration asks of the design:** the temporary components and contracts it needs, each added to
   steps 3 and 4 and marked as temporary, with what removes it.

This is the idea of the migration, at the level the owner can judge: a page, not a runbook. Its order, its stages
and the checks between them are the work plan's, which keeps the old way working until the new one is proven
([planning-work.md](../planning-work.md#the-path)).

## Unproven mechanisms

Anything the design leans on that nobody here has seen work can appear at any step: what a neighbour's API allows,
whether a store holds the load, whether two systems can be kept in agreement.

1. **It gets a spike before that step's review:** a throwaway build that answers one question. The answer goes in
   the doc; the code doesn't ship. That a mechanism can do something is not a reason to use it that way.
2. **Where a spike can't run before the review,** for want of access or credentials, the mechanism is checked
   against its documentation and the doc says so. The live check becomes the first work item of the work plan,
   before any that leans on it, and the design says what changes for each answer.
3. **Every one is listed,** with how and when it was or will be checked.
4. **An answer that breaks something given** in step 1 goes to the owner as a question. It is not designed around.

## Checking it

Before it is handed over, walk it four ways:

- **From each promise down:** every commitment, expectation and rule of step 1 reaches a component, a contract
  and a technology that can carry it.
- **From each component up:** it has one job and a promise it serves; its facts have one writer; its technology
  has a source.
- **As the team that will run it:** is there anything here they have never run, and does the design say so and
  why?
- **As a user on the day of the switch:** what do they see, what can go wrong, and how is it taken back?

Then check it [says enough to plan the work from](../documents/technical-design.md#ready-for-the-work-plan).
