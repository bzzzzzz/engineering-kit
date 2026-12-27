# Designing a product

How to work out a product, a feature area or a new surface before building it: five steps, each deciding one level,
with a review by the owner between them. Read it when starting a product, designing a feature bigger than one pull
request, or adding a client. What the system is made of to do it is a technical design, worked out
afterwards ([architecture.md](architecture.md)). What the design doc looks like, how much of one to
write and where it lives is in [documents/design.md](../documents/design.md), and how each kind of surface should
behave is in [ux.md](ux.md), [cli.md](cli.md) and [api.md](api.md). The order of the work is not part of a design:
it is worked out afterwards, as [planning-work.md](../planning-work.md) says.

## Why in steps

1. **A decision is cheapest at its own level.** A missing concept found by walking examples through the rules
   costs a paragraph; found after the first build, it costs a migration and an API break.
2. **One level at a time.** A review that mixes the pitch, the rules and the schema settles none of them. Each
   step has one question, and the owner answers that one.
3. **Choices are written down when they're made.** The review is the moment the alternatives are known. Rebuilding
   the reasons later takes longer and loses some.

## The steps

Each step decides one level, takes the levels above as given, and leaves the levels below open.

| Step | Decides | Not here (below) |
| --- | --- | --- |
| 1. Value, as the brief | Who it's for, what problem, in what scope, roughly how, what it isn't, how we'll know it worked | Features, flows |
| 2. Golden path | The path that delivers the value, and its commitments | How a step works, screens |
| 3. Workflows | Who does what, in what order, how often, and what they can expect of it | Rules, data, layout, how a target is met |
| 4. Behaviours | Concepts, states, rules, invariants | Components, schema, endpoints, libraries, performance |
| 5. Interface | Content, priority and states per screen or command | Look, final copy, components |

The owner reviews after each step, and step 1 is agreed before anything else is drafted.

### 1. Value

Step 1 is the design's brief: a file of its own, in the shape of [brief.md](../documents/brief.md), agreed before
step 2 is started. It answers the brief's questions for a product or a part of one, and within them it settles:

1. **What it gives the user:** three to five lines, in the user's words, each in the form that fits it. A
   product that informs answers questions ("What should I work on today?", "Why isn't this higher?"). One that
   does work enables actions ("Hand a task to an agent and review the result", "Roll a release back in one
   command"). Most have some of each. Don't force one form into the other: "How do I roll a release back?" is
   an action written as a question, so write the action. They settle feature arguments later: a feature that
   serves none of them needs another reason.
2. **What it is not:** the neighbouring products it could be mistaken for, and what it leaves to them.
3. **The shape of the offering,** where it's decided: who runs it, who pays, which clients.
4. **How we'll know it worked:** one to three measures of the value arriving, not of the service running: how many
   use it, the failure or toil it removes, the time it saves. Each with today's number, or "baseline in the first
   stage of the work" when nobody knows it yet, and the number that would say it worked. They are what the check
   of that stage looks at.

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
4. **Not needed:** what the path doesn't need goes to the Ideas list, not into the commitments. What is out of scope
   is already in the brief.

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
   needs gets no number: it is a line under Open for now (step 4), "measure it in the first stage". A number nobody
   knows yet is written "baseline after the first stage", not guessed. How a target is met is a lower level. Mark the core ones,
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
5. **Decisions:** each rule that could have gone another way gets the alternative and the reason, in a line or two.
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

### After the steps: what the system must hold

A product design ends with the interface. It closes with one more section, which decides nothing new: the list a
[technical design](architecture.md) works from, collected from the steps above, so that whoever designs the system
doesn't have to dig it out.

1. **The commitments,** the core ones marked, each with its number in the golden path.
2. **The expectations,** with their numbers and how each is measured.
3. **The rules and invariants** of step 4, and the limits left open for now.
4. **The surfaces** of the first set: each screen, command or endpoint group, and who uses it.
5. **The people and systems it touches:** every actor of the flows, and every system outside the product that a
   flow reads from, writes to or waits for.
6. **What it leans on that nobody has seen work.** A commitment that rests on something outside the product, most
   often what a neighbour's API allows, is checked before the design is agreed: with a spike, a throwaway build
   that answers one question, or against the neighbour's documentation when a spike can't run. The answer goes in
   the doc, and the commitment says what it rests on. An answer that breaks a commitment reopens it, as a question
   for the owner.

What the system is made of is not decided here: the components, what crosses between them, the data's shape, the
technologies and how today's system becomes the new one are the technical design. A thought of that kind met on
the way goes to Parked, and is handed over with this list.

**What comes after.** A product whose system is new, or changes shape, gets a technical design next, and a work
plan after that ([planning-work.md](../planning-work.md)). A design that adds no component and no contract, as most
features of an existing product do, says so in a line here, naming the components it touches, and needs no
technical design. One small enough for one person or session to build needs no work plan either: it is built from
the design.

## Staying at the level

For whoever writes a step and whoever reviews it, human or agent. A reviewer's brief quotes this section whole.

1. **Decide at the step's level only.** A statement belongs in a step if it answers that step's question in the
   table above.
2. **A thought from a lower level has two outcomes.** If it would change a statement at this level, raise it once,
   in this level's terms. Otherwise it gets one line in the Parked list and no discussion.
3. **Agreed levels are given.** Reopening one needs a contradiction shown from the text, raised once as a question
   for the owner. No redesign in passing.
4. **Only stated constraints exist.** A constraint is what the brief states, from the owner and from what was
   found, and nothing else: [discretion.md](../discretion.md#facts) says what counts as found and what is invented.
   What is real is stated in full: for a system this one replaces, the brief says what exists, who uses it, and what
   is kept, replaced or retired. A product being redesigned has its current docs there, and where the design
   departs from them it says so.
5. **Assumptions and dependencies are listed apart from constraints.** The brief holds the ones known at the start,
   and the design has a list that every step adds to as it meets one. An
   assumption could be wrong: it says how and when it will be checked. A dependency is work outside this design: it
   says what, and what waits for it. Neither is a constraint, and neither is left in the hand-off only. One
   that changes an answer in the brief goes to the owner first.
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
