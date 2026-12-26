# Designing a product

How to work out a product, a feature area or a new surface before building it: seven steps, each deciding one level,
with a review by the owner between them. Read it when starting a product, designing a feature bigger than one pull
request, or adding a client. Where the results live is in [docs.md](../docs.md), how the doc is written up for a
reader who wasn't there is in [write-up.md](write-up.md), and how each kind of surface should behave is in
[ux.md](ux.md), [cli.md](cli.md) and [api.md](api.md).

## Why in steps

1. **A decision is cheapest at its own level.** A missing concept found by walking examples through the rules
   costs a paragraph; found after the first build, it costs a migration and an API break.
2. **One level at a time.** A review that mixes the pitch, the rules and the schema settles none of them. Each
   step has one question, and the owner answers that one.
3. **Detail goes where it will be used soon.** The next stage is planned down to pieces someone can build; the
   stages after it are an outline, because a detailed plan for work three stages away is stale before it's read.
4. **Choices are written down when they're made.** The review is the moment the alternatives are known. Rebuilding
   the reasons later takes longer and loses some.

## The steps

Each step decides one level, takes the levels above as given, and leaves the levels below open.

| Step | Decides | Not here (below) |
| --- | --- | --- |
| 1. Value | Who it's for, what problem, what it isn't, how we'll know it worked | Features, flows |
| 2. Golden path | The path that delivers the value, and its commitments | How a step works, screens |
| 3. Workflows | Who does what, in what order, how often, and what they can expect of it | Rules, data, layout, how a target is met |
| 4. Behaviours | Concepts, states, rules, invariants | Parts, schema, endpoints, libraries, performance |
| 5. Interface | Content, priority and states per screen or command | Look, final copy, components |
| 6. Parts | The parts and the job of each, which part owns each fact, what crosses between them, who each acts as, what happens when a neighbour fails | Schema, endpoints, libraries, code layout |
| 7. Stages | The order of the work, what done means, and the way back | Tasks inside a piece |

The owner reviews after each step. Steps 1 and 2 share one review, since together they are about a page.

### 1. Value

Half a page, in this order:

1. **Who it's for and the problem,** in two or three sentences a stranger would understand.
2. **What it gives the user:** three to five lines, in the user's words, each in the form that fits it. A
   product that informs answers questions ("What should I work on today?", "Why isn't this higher?"). One that
   does work enables actions ("Hand a task to an agent and review the result", "Roll a release back in one
   command"). Most have some of each. Don't force one form into the other: "How do I roll a release back?" is
   an action written as a question, so write the action. They settle feature arguments later: a feature that
   serves none of them needs another reason.
3. **What it is not:** the neighbouring products it could be mistaken for, and what it leaves to them.
4. **The shape of the offering,** where it's decided: who runs it, who pays, which clients.
5. **How we'll know it worked:** one to three measures of the value arriving, not of the service running: how many
   use it, the failure or toil it removes, the time it saves. Each with today's number, or "baseline in stage 1"
   when nobody knows it yet, and the number that would say it worked. They are what stage 1's exit looks at.
6. **Accepted risks:** the dangers the chosen approach takes on purpose, numbered, each with what could go wrong,
   why it's worth taking, and what limits it or would make us change course. A gap left to a later stage or out of
   scope is not a risk. Only the owner accepts one; a risk you see is proposed, not written in.

### 2. Golden path

1. **The path:** the one sequence, start to finish, after which a user has got the value. Five to ten steps, each
   an action and what the user gets back.
2. **Commitments:** what the product must do for the path to work, as numbered, checkable statements grouped by
   area. A hedge ("probably", "to be decided") is a decision not yet made: make it, or ask it at the review. Mark
   the **core** ones: the promises to a user, stated as outcomes, that only a product change could break, about
   five to eight per area. Those are what product.md will hold ([docs.md](../docs.md#productmd)); the rest guide
   the design and stay in its doc.
3. **Actors and roles,** and what each may do, as a table once there is more than one. An actor that acts for
   another, such as an agent or a script run by a person, may do what that one may, unless the owner or a
   commitment says less. A part of the product that acts on its own, such as a scheduled job or a service that
   opens pull requests, is an actor too, and so is a neighbouring system that sends it input others act on.
   A product that runs unattended may have a golden path the system walks, with a person only at its ends.
4. **Out:** what the path doesn't need. It goes to the Ideas list, not into the commitments.

### 3. Workflows

1. **Flows per actor,** each a short numbered sequence, each marked:
   - **loop:** done many times a day or a week. The product is judged on these.
   - **setup:** once, or rarely.
   - **recovery:** after a mistake or a failure. Every loop flow that can go wrong has one.
2. **Commitments the flows add.** A setup or recovery flow, or an actor the path didn't meet, often asks
   something of the product the path didn't. It goes into the same numbered list as step 2's commitments,
   continuing its numbers, marked core or not by the same test, so the design has one list of what the product
   must do. A flow step that asks nothing new cites the commitment it relies on.
3. **User stories** are optional. Write them when a flow step's ask isn't clear from the flow itself: one per such
   step, who, what they do, what they get. A story no flow needs is out.
4. **Expectations:** what users and operators can count on, as numbers, and how each is measured. A table of
   three to six rows, each a measure, how it is measured (the signal, where, and the percentile or window), the
   expectation, and the loop or recovery flow or commitment it serves:

   | Measure | How it's measured | Expectation | Serves |
   | --- | --- | --- | --- |
   | Board opens | Time to first usable view, on a phone, p95 | Under 1 s | Loop: daily triage |
   | Edit survives a failed sync | Time until the edit is stored safely | Under 10 s, none lost | Recovery: offline edit |

   Pick what the product is judged on: the speed of the loop flows, how often they fail, how long a recovery
   takes, what may be lost, and what it may cost to run when that is a constraint. A target no flow or commitment
   needs gets no number: it is a line under Open for now (step 4), "measure it in stage 1". A number nobody knows
   yet is written "baseline after stage 1", not guessed. How a target is met is a lower level. Mark the core ones,
   as for commitments.

   The table is required: a design without one says "none, because" and why. Two kinds of product always have
   rows. One that keeps a record others act on has how fresh it is (time from the fact to its being readable) and
   how complete (the share of what should be there that is). One that judges, such as a verdict, a cause or a
   match, has how often it is wrong each way, as an error budget: "a wrong block in under 1 in 200 runs" is a
   decision, "with high confidence" is a hedge.
5. **Not core:** the flows left out on purpose, in one line, so the next reader doesn't add them back.

### 4. Behaviours

What the system must do for the flows to work, at the level of concepts and rules.

1. **Concepts:** each noun the flows use, what it is, what it belongs to, and its states with the allowed moves
   between them.
2. **Rules and invariants,** as numbered statements: what is computed and from what, what can never happen, who may
   do what, what is kept and for how long.
3. **Limits wait for evidence** ([principles.md](../principles.md#general), General 3). A rule that forbids or
   narrows what an actor may do needs a reason from above: a constraint, a commitment, an invariant that would
   break, or harm that can't be undone or that reaches someone else. "It could go wrong" is not one. A limit
   without such a reason is left out, and gets one line under **Open for now**: what was left open, and what in
   use would show it needs closing. The first version ships open there, and the list is what to look at after
   it has been tried.
4. **Scenarios.** Five to ten concrete examples walked through the rules by hand, each chosen to pull two rules
   against each other: an old unimportant thing against a new urgent one, an action by someone who has just lost
   access. A scenario the rules can't answer, or answer badly, is a missing concept or rule. Fix the rules, and
   keep the scenario as a test case for later. A scenario that only shows something unwanted could happen, with
   no invariant broken, adds a line to Open for now, not a rule.
5. **Choices:** each rule that could have gone another way gets the alternative and the reason, in a line or two.
   Mark the few that pass the bar for a decision entry ([docs.md](../docs.md#decisionsmd)); most don't.

### 5. Interface

1. **Inventory:** every screen, overlay, command or endpoint group the flows touch, including error and empty
   states, each with the flow steps that use it.
2. **Rate each entry twice,** in words.

   **Frequency,** how often it's used:

   | Frequency | Means |
   | --- | --- |
   | Constant | Several times a session |
   | Daily | About once a day |
   | Weekly | About once a week |
   | Sometimes | Now and then, with no rhythm |
   | Once | Once or a few times ever: setup |

   **Necessity,** what happens without it:

   | Necessity | Means |
   | --- | --- |
   | Core | The job can't be done without it, and there is no workaround. A setup screen can be core |
   | Enabler | The job gets done without it, but painfully, or a core flow dead-ends |
   | Nice to have | A clear improvement with a fallback that works |
   | Polish | Finish, or edge cases only |

   Every Core and Enabler says why in one line. Where the product has more than one build or audience,
   necessity is rated for each.
3. **The first set** is every entry rated Core or Enabler. The rest goes to Ideas.
4. **Layout follows frequency:** what is Constant is visible without opening anything; what is Daily or Weekly
   is one step away; the rest may be two.
5. **A wireframe per entry of the first set,** in text: the areas in order, what each holds, the states, and the
   likely next action. For a command-line tool, the command lines and their output instead. No colours, sizes or
   final copy.

   ```
   PHONE · Item                              constant · core
   ┌──────────────────────────────┐
   │ <title>               [Close]│
   │ state: [Start] [Blocked] [Done]   likeliest next first
   │ fields, one per row          │
   │ history, collapsed           │
   └──────────────────────────────┘
   States: loading, saved, conflict (shows the other version).
   Next likely action: Done.
   ```

Mockups at real fidelity come later, per screen, just before that screen is built and once the look is settled.

### 6. Parts

What the product is made of, and what crosses between the pieces, at the level of responsibilities and contracts.
The rules of step 4 say what must hold; this step says which part holds it. A product that is one command-line tool
with no service and no store of its own says so in a few lines and stops.

1. **Context:** the product as one box, the people and systems around it, and what crosses the boundary each way:
   what it reads, what it writes, what it is told and what it tells. Every surface of step 5 is a crossing. A
   diagram, then a line per crossing.
2. **Parts,** each with its one job, and where it runs only where a constraint fixes that. A table: part, job. The
   design says what each part does, not which team builds or runs it: that is the tracker's and the conversation's,
   and a part that exists today may name who runs it only as a fact the reader needs. Every rule of step 4 belongs to
   one part; a rule two parts both enforce has one part that holds it and a reader.
3. **Who owns each fact:** for each concept of step 4 that is stored, the one part that writes it, the parts that
   read it, and how fresh their copy is. A fact two parts write is a contradiction, not a detail.
4. **Contracts:** what crosses between two parts, or between a part and a neighbour, named by what it carries
   (an event, a file, a call, a check result), which side is upstream, and how it changes without breaking the
   other side: its version and what a reader does with one it doesn't know. A contract the levels above already
   define is cited, not redrawn. A contract is never Parked: it is what lets the parts be built apart. The
   contracts follow [Parts and flow](../principles.md#parts-and-flow): what a part needs, its environment included,
   arrives as an input; what it makes leaves as an output; and the flow between parts goes one way, from one
   driver.
5. **Where state lives between steps** of the golden path and of each loop flow that spans parts or takes longer
   than one request: which part holds it, and what is lost if that part restarts.
6. **Trust:** the identity each part acts as, what it may write and where, and the credentials it holds. Two
   questions, answered for every write that reaches another team or another person's code: whose code runs, with
   whose credentials? Who may write an input that others then act on, and what stops anyone else? This is the harm
   that reaches someone else, which open-first never covers; it adds no limit on what the owner may do.
7. **When a neighbour fails:** for each system the parts depend on, what happens while it is down or slow, whether
   the product fails open or closed there and why, and how it catches up after. A recovery flow of step 3 that
   depends on it cites this line.
8. **Choices** at this level, as in step 4: one part or two, push or pull, a store or none, with the alternative
   and the reason.
9. **Unproven mechanisms:** anything the rules or the parts lean on that might not work, most often what a
   neighbour's API allows, gets a spike, a throwaway build that answers one question, before the review. The
   answer goes in the doc; the code doesn't ship. That a mechanism can restrict something is not a reason to use
   it that way. Where a spike can't run before the review, for want of access or credentials, the mechanism is
   checked against its documentation and the doc says so, and the live check becomes the first piece of stage 1,
   before any piece that leans on it. Every unproven mechanism is listed, with how and when it was or will be
   checked. An answer that breaks a rule of step 4 reopens that rule, as a question for the owner.

Platforms, schemas, endpoints and libraries stay below, unless a constraint fixes them. They belong to the spec of
the piece that builds the part.

### 7. Stages

1. **Stage 1 is the golden path end to end,** thin: every step of it works, on the real stack, deployed the way
   it will be. It is planned in pieces of one reviewable pull request each, in order, each with what done means
   and which commitments it covers. Checks, deployment and measuring the expectations of step 3 are pieces of
   stage 1, not a last stage. Where the product has a common case and a rarer one, the path stage 1 builds is the
   common one, or the doc says why not.
2. **Coverage:** a table with a row for each step of the golden path, each core commitment and each core
   expectation, naming the stage-1 piece that delivers it, or "stage 2" with the reason it can wait. A row with
   neither is a gap.
3. **Stage 1 is done when** real users have worked on it for a stated time, each expectation of step 3 and each
   measure of how we'll know it worked has a measured number, and the Open-for-now list has been read against what
   happened. This is the stage's last piece, not a line under it; the pieces' own "done" lines don't add up to it.
4. **The way back:** for each stage, how its users go back to what they had if it goes wrong, and what can stop
   or undo the product's own actions while it runs. Something stage 1's users depend on gets its stop in stage 1.
5. **Detection and escape before enforcement.** A piece that makes something required or blocking, or that acts
   on other people's work without asking, comes after the alerts that would show it failing and the way to stop
   or override it.
6. **Switch-over,** when the Constraints name what exists today: while both run, which one does what and how they
   don't step on each other; how existing users and their data move over; and when the old one retires. Each is a
   piece or a stage-2 line, never left to the end.
7. **Waits on other work:** a piece built in another subsystem, or one that waits for work outside this design,
   names that work and what the piece needs from it in the doc, not only in a tracker. Who does it isn't the doc's.
   Where a plan above this design orders the subsystems, the stage says which of its stages it serves and that it
   gives what that stage expects of it.
8. **Stage 2** is the rest of the first set: areas in order, a line or two each, no pieces.
9. **Ideas** is the list of what's left, one line each, in no order. Nothing here is a commitment.

## Staying at the level

For whoever writes a step and whoever reviews it, human or agent. A reviewer's brief quotes this section whole.

1. **Decide at the step's level only.** A statement belongs in a step if it answers that step's question in the
   table above.
2. **A thought from a lower level has two outcomes.** If it would change a statement at this level, raise it once,
   in this level's terms. Otherwise it gets one line in the Parked list and no discussion.
3. **Agreed levels are given.** Reopening one needs a contradiction shown from the text, raised once as a question
   for the owner. No redesign in passing.
4. **Only stated constraints exist.** The design opens by stating its constraints, from the owner and from what the
   repository shows: as facts in a prose opening in the shape of [write-up.md](write-up.md), or as a Constraints list.
   Nothing else is a constraint: no imagined organisation, legacy system, migration, compliance regime, scale, process,
   or misuse by the owner or the tools they run. What is real is stated, though: when the owner, the repository or a doc
   above names a system this one replaces, its users, or a size, it is stated, in the opening's Background or under the
   list's **Today**: what exists, who uses it, and what is kept, replaced or retired. A product being redesigned has its
   current docs here, and where the design departs from them it says so.
5. **Assumptions and dependencies are listed apart from constraints,** in one list beside them, or in the opening's How
   it's built, that every step adds to as it meets one: most are found in Parts and Stages, not at the start. An
   assumption could be wrong: it says how and when it will be checked. A dependency is work outside this design: it says
   what, and which piece waits for it. Neither is a constraint, and neither is left in the hand-off only.
6. **Use cases come from the doc.** A scenario uses only actors and concepts already written down. An edge case
   counts only if it is a recovery flow or breaks an invariant.
7. **One step ahead, only where it pays.** Three tests, all required: it changes a decision at this step, it is
   inside the scope the owner set, and the owner would miss it if it were gone. Doing the next step's work fails
   the second.

Three thoughts at the Behaviours level, for a ranked list with loose due dates:

- In level: "A loose due date never becomes overdue. What does its score do after the date passes?"
- Below, parked: "Due needs two columns or a tagged type."
- Imagined, dropped: "A manager will want to pin items above the ranking."
- A limit nobody asked for, left open: "A script acting for the person should only edit items it created."

### Reviewing a step

1. **Every finding quotes the statement it challenges.**
2. **The test:** would fixing it change a statement in this step? If the fix belongs to a lower level, it isn't a
   finding.
3. **Four kinds only:**
   - **Contradiction:** two statements disagree, or one disagrees with a level above. The levels above include
     the docs this design takes as given: the product's or the parent's product.md, and any doc that defines the
     contracts between its subsystems. A contradiction with one of those is a finding even if the design never
     cites it.
   - **Gap:** something above needs it and nothing here provides it. A section the step requires that is missing,
     with no "none, because" line, is a gap.
   - **Ambiguity:** two readers would decide differently at this level.
   - **Unneeded:** nothing above asks for it. A limit on what an actor may do is unneeded unless something
     above names the harm it prevents.
4. **At most seven findings, ranked.** "Nothing" is a valid report.
5. **At most three parked lines,** one line each, for lower-level risks worth remembering.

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
   [write-up.md](write-up.md), with the owner's few shaping calls asked first, then shaped by the owner's remarks. If
   what it's for turns out to be open, or stage 1 outgrows about ten pieces, stop and go step by step.
7. **Nothing to design,** when what it should do is settled and only how to build it is open: no design.

A design is one of five documents written before code, and which one fits depends on what is still open:

| What is open | Size | What is written | Reviewed |
| --- | --- | --- | --- |
| What it should be | Each level needs its own review | A design: the seven steps | Step by step |
| What it should be | Short without losing what matters | A short design: the seven steps in one doc | Once |
| What it should be, within a scope the owner set | A project, stage 1 of about ten pieces | A scoped design: the whole doc in one pass | Once, then by the owner's remarks |
| How to build it | Several pull requests | A spec of the change and its pieces: a small technical design, then the order | Once |
| How to build it | One pull request | An implementation spec: the behaviour, the edge cases, the tests | Only its open calls |

The first three decide what the product does, and live in `work/` until built. The last two take that as given:
they decide how the code changes. A spec of pieces is kept where the work is tracked until the last piece is in,
and an implementation spec isn't kept at all.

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
