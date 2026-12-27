---
name: plan-work
description: >-
  Use when the user runs /plan-work, or asks how to get from an agreed
  technical design to the thing built: "plan the work for this design",
  "what are the stages", "break this into milestones", "cut stage 2 into
  work items", "what do we hand out first", "continue the plan". Takes an
  agreed technical design (or a shape that fits in one read, which it
  writes down and agrees first), checks that its components and
  technologies are defined well enough to plan from, finds out what they
  take to obtain for the team that builds them, and writes a work plan: the
  path as a series of working states that are connected end to end from the
  first stage, the stages, and for the next stage the work items, each
  defined well enough for a person or an agent who was not in the design to
  own it. Stops for the owner's approval and builds nothing. Not for
  deciding what to build (/design) or what the system is made of
  (/design-architecture), for
  working out how one work item is done
  (/plan-solution, /build-in-pieces, /implement), or for cutting up a change
  that is already written (/split-pr).
argument-hint: "<design or track> [stage to cut] | continue"
user-invocable: true
---

# Plan the work

$ARGUMENTS

A technical design says which components the system is made of. This
works out the route to it: which few of them work together end to end
first, how that grows, where the threads of work join, how it reaches its
users, what each person or agent takes on, and what all of it takes for
the team that will build it. The route is the real work here. A list of
the design's components, each to be built and then joined, is not a plan.

How the path, the stages and the work items are worked out is in
`${CLAUDE_PLUGIN_ROOT}/engineering/planning-work.md`. What a work plan is
as a document, its shape, how it is agreed and where it lives are in
`${CLAUDE_PLUGIN_ROOT}/engineering/documents/work-plan.md`, with the rules
for the text in the README beside it, and what a technical design has
to say before a plan starts in `technical-design.md` there. Read all
four in full before planning. Read `${CLAUDE_PLUGIN_ROOT}/engineering/discretion.md` for what
you decide, call out or ask first, and
`${CLAUDE_PLUGIN_ROOT}/engineering/effort.md` before giving a size.

This skill never does it all in one turn. A turn ends wherever the owner's
answer is needed: a hole in the design, the short design it had to write,
the plan itself, or the plan for the next stage.

## Rules

- **The technical design is given, and whole.** The plan never decides it
  on the way and never leaves a part of it to a work item. What planning
  finds wrong or missing in it goes to the owner, and the design changes
  first.
- **No plan around a hole.** If the components, their contracts or their
  technologies aren't defined, stop and say what is missing. A product
  design alone is such a hole.
- **The plan is real.** What a technology takes to obtain here is found
  out, never assumed, as effort.md says.
- **Nothing is built,** not a first work item, not a spike. A question
  only building can answer becomes the first work item of the plan.
- **Only the next stage gets work items.** The ones after it stay an
  outline.
- **A work item says its outside.** Its result, the components it adds or
  changes, where it connects, what it builds on, what is out, its check,
  what it needs and what isn't known. How it is done is its owner's. What
  the system is made of never is.

## 1. Is it this

A session that starts with "continue", or names a stage of a plan that is
already approved, goes to [step 9](#9-at-the-end-of-a-stage).

It belongs here when the components of what is built are settled, and
getting there takes more than one person or session carries in one go:
several stages, or several work items someone else will take.

Otherwise say which skill fits, and stop:

- What to build is still open: `/design`.
- What it does is settled and its components aren't defined yet:
  `/design-architecture`, for the technical design.
- The work is one work item, and the question is how it is done:
  `/implement` for one pull request, `/build-in-pieces` for several,
  `/plan-solution` when it reaches outside the code.
- The change is already written: `/split-pr`.

## 2. Read what is being built

Find the agreed technical design and what it starts from, the product
design or the brief: the path the owner gave, the track's files in
`docs/dev/work/` (`<track>-architecture.md`, `<track>-design.md`,
`<track>-brief.md`) or wherever the repository keeps them, or the
task in its tracker. Read both whole. Then read what exists today as far as
the design leans on it: the code and the docs for the parts it changes,
replaces or connects to.

Check the design against planning-work.md's "Before planning" and
technical-design.md's "Ready for the work plan". For each of its
questions, find the place in the design that answers it. A technology
with no source or no proof that it can be used here is a hole like any
other.

- **All answered:** go on.
- **Nothing is written down, and the shape fits in one read:** write it as
  a short Design section, in spec.md's sense: the parts that are new or
  change, what crosses between them, the stored data, what the user sees.
  Where the work has no agreed brief either, agree one first, as brief.md
  says. Show the section, ask for a yes to its text, and stop. It is the
  design the plan takes as given.
- **A small hole:** say what is missing and what you would write, ask, and
  put the answer into the design.
- **A large hole,** a shape that needs a review per level, or a product
  design with no components under it: say so, name what is missing,
  suggest `/design-architecture` for the technical design, and stop.
- **A question only building can answer:** note it. It becomes the first
  work item.

## 3. Find out what it takes here

Follow planning-work.md's "In the reality of those who build it". List
what the design needs that isn't there today. For each, find how this team
gets one: how the last one was added in this repository and the ones
beside it, what the organization's own guides say, and what the owner
knows. Ask the owner, in one question, about each that the sources don't
settle. Write down what has to be done, who can do it, what it waits for
and for how long, with where each fact comes from.

If one of them costs far more than the design assumed, stop and take it to
the owner as a question about the design.

## 4. Find the path

Work it out before writing anything, in this order:

1. **The thinnest thread.** The one case that runs from one end of the
   design to the other and delivers something to someone. Say what in it
   may be crude: fixed, manual, single-case.
2. **What grows from it.** List what the design still needs once the
   thread runs, each as something more that works: a second case, a real
   lookup where the fixed value was, a job where the person was.
3. **The threads.** Which of these can grow side by side, each connected
   end to end on its own. For each pair that has to meet: the earliest
   point where both are thin and working. That is the join.
4. **What must come early:** the costly choices, the unproven mechanisms,
   and the long waits step 3 found. Where something takes long to get, say
   what the first thread runs on until it is there.
5. **What exists today:** how the old way keeps working, where the new one
   is proven, and where the switch is.
6. **How it reaches its users:** who first, who next, and what is checked
   before each widening.

Then look at the end of the path. If its last step joins things, go back to
point 3 and move the join earlier.

## 5. Lay out the stages and cut the next one

Group the path into stages by planning-work.md's "Stages": each a state
worth stopping at, named by what is true at its end, with its check and its
way back.

Cut the first stage into work items by "Work items", or the stage the owner
named when the plan already exists. For each, write the lines the shape
asks for, with the components it adds or changes. Stop defining a work
item where the next answer would change nothing outside it. Nothing about
the system's shape is left to its owner: if a work item can't be written
without such a choice, that is a hole in the design, and it goes back to
step 2. What step 3 found is a work item or a named wait.

Give the later stages a few lines each.

## 6. Check it

Walk the plan as planning-work.md's "Checking a plan" says, every line of
it. Fix what fails, and walk it again when a fix moved a stage or a join.

## 7. Get approval

Write the plan in work-plan.md's shape and save it in a directory outside
the repository (the session's scratchpad or a temporary directory), beside
the design if that is outside too.

- **In a conversation:** give its full path. In the reply, give the path of
  the work in a few lines, the stages a line each, the first stage's work
  items a line each, and the marked decisions. Ask the decisions and the
  go-ahead in one AskUserQuestion, with the option the plan assumes first.
- **Where the work is a task in a tracker:** ask on the task, with the
  whole plan in the question. In an unattended run, the run ends there.

Put the answers into the plan. If they change a stage, the order or a
join, show the changed part again.

## 8. Record it

Once approved, the plan goes where work-plan.md's "Where it lives" says.

- **In the repository's own files:** the track's doc, with the design and
  the brief beside it. Open a pull request with them unless the track's
  files already go in another way, and say which.
- **In a tracker outside the repository:** list the tasks you would add,
  one line each, and add the ones the owner confirms. A run with nobody in
  it adds them. Nothing committed names them.

Report where the plan is, which work items can be taken now and which of
them can run side by side, and for each the skill that fits how it is done:
`/implement`, `/build-in-pieces` or `/plan-solution`. Don't start any.

## 9. At the end of a stage

Every later session starts here.

1. **Read where things stand:** the plan, the design, which work items are
   done, and what was added along the way. Never rewrite the plan from
   memory.
2. **Has the stage's check passed?** If not, the stage isn't done, whatever
   is ticked. Say what the check still needs. Work it shows is missing is
   new work items in this stage.
3. **Read the rest of the plan against what happened** and what changed
   around the work: a join that moved, a stage that is no longer needed, an
   order that should change. These are the owner's: show what changes and
   why.
4. **Cut the next stage into work items,** as in steps 3 to 6 for that
   stage, and get approval as in step 7.
5. **After the last stage,** check the whole against the brief. Something
   missing is one more work item. Then the track's doc dissolves as the
   project's rules say.
