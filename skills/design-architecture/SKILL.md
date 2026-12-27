---
name: design-architecture
description: >-
  Use when the user runs /design-architecture, or asks for a technical
  design or the architecture of a system whose product behaviour is settled:
  "design the architecture for X", "technical design for this product
  design", "what should this be made of", "how do we move from the old
  system to the new one", "continue the architecture". Applies the method
  from the engineering knowledge base (engineering/design/architecture.md),
  one level at a time, stopping for the owner's review after each step. It
  starts from an agreed product design, or from a brief when the product
  stays as it is. First it collects the facts: what exists today, how this
  organization and codebase already build and run such things, what the
  world offers for what is new here, and what the owner prefers. Then the
  components and what each is for, the contracts and stored data, the
  technology of each component with where the choice comes from, and the
  migration from what runs today. Not for what the product does for its
  users (/design), for the order of the work (/plan-work), or for a shape
  that fits in one read (/implement, /build-in-pieces). Writes the design
  into the repository as a draft pull request. Never writes product code.
argument-hint: "<what to design, or the product design it follows> | continue"
user-invocable: true
---

# Design the architecture

$ARGUMENTS

The method lives in the base: `${CLAUDE_PLUGIN_ROOT}/engineering/design/architecture.md` holds the six steps and
what each produces, and `${CLAUDE_PLUGIN_ROOT}/engineering/design/product.md` holds "Staying at the level" and
"Reviewing a step", which bind here too. What the document is, is in
`${CLAUDE_PLUGIN_ROOT}/engineering/documents/technical-design.md`, with the rules for the text in that folder's
README and the brief in `brief.md`. This skill is the procedure. Read those in full before anything else, every
time, and `${CLAUDE_PLUGIN_ROOT}/engineering/discretion.md`, `effort.md`, `principles.md` and `stack.md` beside
them. Keep the user posted with one short line at each move.

The mechanics of the branch, the commits, the reviewer, the read as a stranger and the pull request are the same
as for a product design, and are written once, in `${CLAUDE_PLUGIN_ROOT}/skills/design/SKILL.md`. Read it, and
follow the parts this skill names.

## Rules

- **Facts before choices.** Nothing is chosen until Ground is collected and the owner has read it. A technology
  named from memory, with no look at what is used here, is a mistake even when it is a good technology.
- **The way here wins unless the owner says otherwise.** What this system and this organization already use is
  taken where it does the job. Going off it is the owner's decision, asked with what the usual way can't do, shown
  by a fact, and what being the exception costs. Never made in passing, and never because something is newer or
  nicer.
- **Every line has a source.** What exists, how it is done here, what the world offers: each says where it was
  found, and what was found outside says when. What can't be found is asked for, not written.
- **What the product does is given.** This design changes none of it. If the work shows that what users see has
  to change, stop and take it to the owner.
- **One step per turn, and the owner says when to go on,** as `/design` works: draft, stop, wait. Answering a
  step's calls is not a go-ahead.
- **Whole before it is planned.** Every component, contract and technology is decided here. Nothing is left for a
  work item, except a question only building can answer, which is listed as unproven with what changes for each
  answer.
- **No product code.** A spike is throwaway, lives outside the repository's source, and only its answer goes into
  the doc.
- **Never write to the default branch,** and **the doc reads without this skill and without the tracker,** as
  `/design`'s rules say.

## 1. Is it this

1. **What the product does is open:** `/design` first. Say so and stop.
2. **The shape fits in one read:** it is a spec's Design section. Suggest `/implement` or `/build-in-pieces` and
   stop.
3. **One component and nothing new under it:** a few lines at the end of the product design, as
   technical-design.md's "Scaling it" says. Look up what is used here all the same, write the lines, and stop.
4. **Otherwise** say in a line which scale it is: a system in full, a feature area of an existing one, or a
   scoped one drafted whole after Ground is agreed.

## 2. What is given

1. Read the repository: `CLAUDE.md`, the README, the docs index, product.md, architecture.md, decisions.md, the
   engineering principles and `docs/dev/work/`, at the root and in the folder of any subproject touched.
2. **After a product design:** find it and its brief, and say they are given. If its closing section, what the
   system must hold, is missing or thin, collect the list from its steps, show it to the owner and have it added
   there before going on. Write no new brief.
3. **With the product left as it is:** write the brief, `<name>-brief.md`, in brief.md's shape, and get the
   owner's yes to its text before anything else, as `/design`'s section 2 says.
4. **Branch,** as `/design`'s Start, point 6, says, named `architecture-<name>`. Create
   `work/<name>-architecture.md` beside the product design or the brief, with a row in the index, and this
   skeleton:

```markdown
# <Name>: technical design

<What system is designed, in a sentence or two.> It starts from [<the product design or the brief>](<file>).
Design in progress. Agreed so far: what is given.

## Concepts

## What it must hold

## Ground

## Components

## Contracts and data

## Runtime

## Migration

## Decisions

## Unproven mechanisms

## Assumptions and dependencies

## Parked

Thoughts from a lower level than the step that met them. One line each, not discussed until their step.

## Ideas

Outside the scope. Not commitments.
```

5. Fill **What it must hold** by citing what is above, and what is fixed. Ask the owner only what the sources
   leave open.

## 3. Ground

The step this design stands on. Take the time it needs.

1. **List the needs** the system will have, from what it must hold: somewhere to run, somewhere to store,
   a way to talk to each neighbour, identity and secrets, build and deploy, watching and paging, and whatever this
   system needs beyond those.
2. **What exists today.** Read the code, the configuration and the docs of every part of the present system the
   design touches. Delegate independent threads to explore subagents, and check yourself the facts the shape will
   rest on. When something is replaced, list what it does without anyone calling it out, as architecture.md says.
3. **How it is done here.** For each need, look in this order, and write down where each answer was found:
   - the repository itself: what it runs on, stores in and deploys with;
   - the organization's written standards, platform guides and templates, wherever this session can reach them:
     the repository's docs, its CLAUDE.md, linked wikis, connected tools;
   - the neighbouring services and repositories, for what is really done;
   - the owner, for what none of these show.

   If the session can reach nothing beyond this repository, say so, and ask the owner for the standards or for
   who knows them. Don't fill the gap from general knowledge.
4. **What the world offers,** for each need nothing here meets, and for each where the way here is in doubt.
   Search and read the current documentation, and how others solved the same problem: don't answer from memory,
   which is out of date for anything that moves. Note the version and the date. With no organization around the
   project, start from stack.md.
5. **Ask the owner for their preferences,** once, in one AskUserQuestion, after showing what was found: what is
   fixed for them, what they lean towards and why, what they have had trouble with. Where a preference goes
   against the way here, say what that costs in the same message.
6. **Write Ground:** what exists today, then the table, a row per need. No choices in it.
7. **Commit and hand off:** what was found, what couldn't be found and who might know, where the written standard
   and the practice differ, and where the way here is in doubt. Stop for the owner's review.

## 4. The loop

Components, Contracts and data, Runtime and Migration are one pass each of `/design`'s loop (its section 3), with
architecture.md's table as the levels:

1. **Draft the step** in its section, in the shape architecture.md gives for it.
2. **Check your own draft:** nothing from a lower step; every part the step asks for is there or says "none,
   because"; every statement agrees with what is given and with Ground. In Components, every component has its
   kind in general terms and names no product, language or framework, every promise has a component and every
   component a promise. In Runtime, every choice names its source and carries its proof, and each one off the
   way here is a call for the owner, not a line in the table. In Migration, each temporary component is back in
   Components and Contracts.
3. **Before drafting Runtime, run the discovery again,** now for each component's kind and each candidate, as
   section 3 did for the needs: the organization's rules, standards and guides for that kind, who runs it, how
   the neighbouring services use it, and the candidate's current documentation, searched and read now. Put what
   you find into Ground first. Then for each choice write the proof architecture.md's step 5 asks for: that it
   may be used here, is available, does what the kind expects, fits what is fixed, and is used as recommended. A
   choice you can't prove is not written as chosen: spike it, ask who runs the platform or the owner, or take
   another candidate.
4. **Spike** what is unproven at this step before the review, or say why it can't run now and how it was checked
   instead.
5. **Review** with the subagent of `/design`'s section 4 for Components, Contracts and data, and Runtime of a
   system in full, or when the owner asks. Give it this step's row of architecture.md's table, Ground, and what
   is given, and ask it also for any choice with no source or no proof and any component with no promise.
6. **Commit, hand off, wait,** as `/design`'s loop says: the step, what you assumed, the calls that are the
   owner's in one AskUserQuestion with your recommendation first. When they say to go on, update "Agreed so far"
   and start the next step.

A scoped design drafts the four steps in one pass after Ground is agreed, and is reviewed once. If a call turns
up whose answer would change a section already written, or something turns out unproven, stop there and go on
step by step.

## 5. Finish

After the owner agrees Migration:

1. **Check it,** by architecture.md's "Checking it" and technical-design.md's "Ready for the work plan". A
   question it can't answer goes to the owner. It isn't made up.
2. **Place what is permanent,** by technical-design.md's "Where it lives": components, contracts and named
   mechanisms into architecture.md, and into decisions.md the few choices that pass its tests, a choice off the
   organization's usual way among them. For a feature, nothing moves until it is built.
3. **Make it ready for its readers** and **read it as a stranger,** as technical-design.md and `/design`'s
   Finish, point 5, say. The working notes go.
4. **Check** the links and the formatters, then **the pull request,** as `/design`'s Finish says. The
   description: what system was designed and from what, the components and what each is for, the technologies
   with any that are new here or off the usual way, the migration in a few lines, and what is still unproven.
5. **Report:** the PR link, where the branch is checked out, and what comes next, in a line. `/plan-work` when
   building it is more than one person or session carries; `/implement` or `/build-in-pieces` when it is not.
   Don't start it.
