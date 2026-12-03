---
name: plan-solution
description: >-
  Use when the user runs /plan-solution, or asks to plan how to get something
  done that is understood but takes several steps: a migration, an adoption
  of a platform or tool, an upgrade, a rollout, a consolidation, a
  decommission. "Plan the move to X", "what would it take to switch to Y",
  "lay out the steps to get Z", "collect what's needed and give me a plan".
  Collects the facts (how things work today, what the target requires, how
  others did it), finds the gap, and writes a plan a person can act on: what
  changes in the code, what has to be set up, what has to be run, in what
  order, with how each step is checked and undone, and what is still unknown.
  Read-only: changes no code and contacts nobody. Not for deciding what a
  product should be (/design) or for work that fits one pull request
  (/implement).
argument-hint: "<what to achieve> [constraints]"
user-invocable: true
---

# Plan a solution

$ARGUMENTS

The goal is known; the way there is several steps across code, setup and
operations, and nobody has laid them out. Collect what is true, then write
the plan: detailed enough that someone could start the first step today,
short enough to read in ten minutes.

If the request is really about what to build and for whom, say so and
suggest `/design`. If it fits one pull request, suggest `/implement`. Stop
in both cases.

## Rules

- **Read-only.** Change no code, config or system. File no ticket, request no
  access, message nobody. A throwaway experiment to settle a fact lives in
  the scratchpad directory, and only its answer goes into the plan.
- **Facts have sources.** Every statement about how something works today or
  what the target requires comes from something you read: a file, a doc, a
  command's output, a change someone else made. Name it. What you couldn't
  confirm is written as an assumption or an open question, never as a fact.
- **Don't invent the organisation.** A process, an owner, a tool or a lead
  time appears in the plan only if you found it. Otherwise the plan says
  what has to be found out and who is likely to know.
- **Only what the goal needs.** No clean-ups, upgrades or redesigns that
  happen to be nearby. One worth doing is a line under Out of scope.
- **Keep internal details inside.** Search internal sources with the tools
  the session has. On the public web, search for public tools and standards
  in general terms, without project, company or system names.
- **Investigate first, ask after.** Ask the user only what reading can't
  settle, in one round.

## 1. Frame it

From the request and a first look, write down four things. They head the
plan, and everything else is judged against them.

- **The end state:** what is true when this is done, as something checkable.
- **The start:** what exists today, in one or two lines.
- **Constraints:** what must keep working while it happens, what must not
  change, a deadline, who has to approve. Only what the user said or the
  sources show.
- **Scope:** which systems, repositories and environments are in.

## 2. Collect how it works today

Read the current state end to end, along every aspect the goal touches. For
a typical change that is: how it is built, configured, shipped, run,
observed and rolled back; where its data and secrets live; who and what
depends on it and how they would notice a change.

Read the code and config, the CI and release definitions, the scripts, the
runbooks and docs. Follow each aspect to where it actually happens: a doc
that describes a step is weaker evidence than the script that performs it.
Note what is surprising or non-standard: those are the steps the target's
standard path won't cover.

## 3. Collect what the target requires

Find the best sources for the target state, in this order of value:

1. **A precedent.** Something similar that already made the same move: its
   pull requests, its config as it is now, its write-up. It shows the real
   steps, including the ones the guide leaves out. Look for one before
   anything else, and read more than one if they differ.
2. **The official guide** for the target: onboarding docs, requirements,
   limits, templates, checklists. Check its date against the precedent.
3. **The owners' channels:** FAQs, known issues, announcements about what is
   changing or deprecated.

Use whatever the session can reach: the repositories, internal docs and
wikis through their connectors, the web for public tools. If a source that
should exist can't be reached, say which, and carry on with what you have.

Write down what the target demands (prerequisites, required structure,
access, approvals, quotas), what it gives for free, and what it doesn't
support.

## 4. Find the gap

Go aspect by aspect: how it is today, how it has to be, what closes the
difference. Three outcomes matter most:

- **No equivalent.** Something today's setup does that the target doesn't.
  It needs a decision: drop it, replace it, or keep it another way.
- **Not known.** A difference you couldn't size because a fact is missing.
  It becomes an open question, and a step that answers it.
- **Someone else's move.** A change that another team or an approver has to
  make. Those set the timeline.

## 5. Lay out the work

Sort what closes the gap into three kinds:

- **Changes:** edits to code, config, build or pipeline definitions, by
  repository. Each sized to about one pull request.
- **Setup:** things that have to exist outside the code before a step can
  run: access, accounts, resources, quotas, secrets, registrations,
  approvals. Each with who can do it and how long it takes, where known.
- **Execution:** things that are run or done once: a migration, a deploy to
  each environment, a cutover, a verification, a clean-up.

Then order them:

1. **By dependency.** A step comes after everything it needs.
2. **Long waits start first.** Requests to other people go out at the
   beginning, so the wait runs beside the work.
3. **The biggest unknown early.** If one question could change the plan, the
   first step is the smallest experiment that answers it.
4. **The old way keeps working until the new one is proven.** Build the new
   path beside the old, prove it where a failure is cheap, then move real
   use over, least critical first.
5. **The switch is small and can be undone.** Name the point after which
   going back is no longer cheap, and what must be true before crossing it.
6. **Removal last,** after the new path has run long enough to trust.

Group the steps into a few phases, each ending in something that can be
checked. Mark steps that can run in parallel. For every step, know: what is
done and where, who can do it, what it waits for, how you tell it worked,
and how it is undone.

## 6. Check the plan

Walk it from the first step as the person who has to do it:

- Does each step have everything it needs from the steps before it?
- Is every gap from step 4 closed by a step, or listed as out of scope?
- Does each open question have a step that answers it, placed before the
  first step that depends on the answer?
- Is there a step the end state doesn't need? Take it out.
- At each step, if it fails, is it clear what to do?

## 7. Write the plan

Follow `write-like-human`: the takeaway first, plain words, one idea leading
to the next. Paths, commands and names where they save the reader a search;
no code beyond a line or two. Aim for one to three pages. Leave out a
section that has nothing in it.

```markdown
# <Goal, as a phrase>

<Three or four sentences: what this achieves, the approach, how big it is
(pull requests, setup items, other teams involved), and the main risk.>

## Today and target

<The aspects that change, each as today → target. A table when there are
more than three. One line on what stays as it is.>

## What changes in the code

<By repository: each change, a line or two, sized as a pull request.>

## What has to be set up

<Each item: what, who can do it, how long it takes, which step needs it.>

## Steps

### Phase 1: <what is true at the end of it>

1. **<Step>.** <What is done and where.> Needs: <steps or setup>. Done
   when: <the check>. Undo: <how>.

## Decisions

<Choices that are the reader's to make, each with the options, the one the
plan assumes and why, and what changes if they pick another.>

## Open questions and assumptions

<Each one, who is likely to know, and the step it blocks.>

## Out of scope

## Sources

<What the plan rests on: precedents, guides, the files that show today's
state.>
```

## 8. Hand it over

Save the plan as a Markdown file in the session's scratchpad directory and
give its full path. In the reply, give the summary, the phases in a line
each, the decisions and the open questions. Ask the decisions in one
question, with the option the plan assumes first.

The plan goes into a repository or a tracker only when the user asks. Then
follow the repository's own rules for where plans and status live
(`${CLAUDE_PLUGIN_ROOT}/engineering/docs.md` where it has none): in a repository that
tracks its work in a tracker outside it, the steps become items there and
no plan file is committed.

Don't start the first step. Name it, and the skill that fits it.
