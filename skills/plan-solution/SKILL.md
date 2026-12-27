---
name: plan-solution
description: >-
  Use when the user runs /plan-solution, or asks to plan how to get something
  done that is understood but takes several steps: a migration, an adoption
  of a platform or tool, an upgrade, a rollout, a consolidation, a
  decommission. "Plan the move to X", "what would it take to switch to Y",
  "lay out the steps to get Z", "collect what's needed and give me a plan".
  Collects the facts (how things work today, what the target requires, how
  others did it), finds the gap, agrees a brief with the user (what, why,
  the scope, the approach), and writes a plan a person can act on: what
  changes in the code, what has to be set up, what has to be run, in what
  order, with how each step is checked and undone, and what is still unknown.
  Read-only: changes no code and contacts nobody. Not for deciding what a
  product should be (/design) or what a new system is made of
  (/design-architecture), for the path from a design to the thing
  built, in stages and work items (/plan-work), or for work that fits one
  pull request (/implement).
argument-hint: "<what to achieve> [constraints]"
user-invocable: true
---

# Plan a solution

$ARGUMENTS

The goal is known; the way there is several steps across code, setup and
operations, and nobody has laid them out. Collect what is true, agree what
is being done in a brief, then write the plan: detailed enough that someone
could start the first step today.

What a brief and a plan are, their shapes and how each is agreed
are in `${CLAUDE_PLUGIN_ROOT}/engineering/documents/` (`brief.md`,
`plan.md` and the rules for the text in its README). Read them in
full before writing either. Read `${CLAUDE_PLUGIN_ROOT}/engineering/discretion.md` too: it says what you decide
on your own, what you call out, and what you ask first, and how to ask.
Read `${CLAUDE_PLUGIN_ROOT}/engineering/effort.md` before stating a size, a
wait or who has to do a step: it says how to find out who really has to be
involved.

If the request is really about what to build and for whom, say so and
suggest `/design`. If the system being moved to is not designed yet (its
components, its technologies, how the old one becomes the new), suggest
`/design-architecture`: its migration section is the idea this plan then
turns into steps. If it fits one pull request, suggest `/implement`. Stop
in each case.

## Rules

- **Read-only.** Change no code, config or system. File no ticket, request no
  access, message nobody. A throwaway experiment to settle a fact lives in
  the scratchpad directory, and only its answer goes into the plan.
- **Facts have sources, and nothing is invented,** as
  `${CLAUDE_PLUGIN_ROOT}/engineering/discretion.md` says. Every statement about
  how something works today or what the target requires comes from something
  you read: a file, a doc, a command's output, a change someone else made.
  Name it. A process, an owner, a tool or a lead time appears in the plan
  only if you found it. Otherwise the plan says what has to be found out
  and who is likely to know.
- **Only what the goal needs.** No clean-ups, upgrades or redesigns that
  happen to be nearby. One worth doing is a line under Out of scope.
- **Keep internal details inside.** Search internal sources with the tools
  the session has. On the public web, search for public tools and standards
  in general terms, without project, company or system names.
- **Investigate first, ask after.** Ask the user only what reading can't
  settle, with the brief.

## 1. Frame it

From the request and a first look, write down four things. They go into
the brief, and everything else is judged against them.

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

## 5. Agree the brief

Now that the gap is known, and before the work is laid out, write the brief
in brief.md's shape: what is achieved and the end state that shows it, why,
what exists today, what is in and out of scope, what must keep working
while it happens, the approach in a few sentences with the main alternative,
the assumptions and what you couldn't confirm, and the risks for the owner
to accept, such as a step that can't be undone. Save it as
`<name>-brief.md` in the session's scratchpad directory.

Put its whole text in the reply, with its path, the calls you made and the
assumptions you are least sure of, numbered, your recommendation first.
Then stop. Go on only when the owner says yes to the text, as brief.md's
"How it is agreed" says. A brief the owner already agreed is taken as given.

## 6. Lay out the work

Sort what closes the gap into changes, setup and execution, order the steps
and group them into phases, as "The work" in plan.md says. The code changes
are pieces, cut by `${CLAUDE_PLUGIN_ROOT}/engineering/pieces.md`.

## 7. Check the plan

Walk it from the first step as the person who has to do it:

- Does each step have everything it needs from the steps before it?
- Is every gap from step 4 closed by a step, or listed as out of scope?
- Does each open question have a step that answers it, placed before the
  first step that depends on the answer?
- Is there a step the end state doesn't need? Take it out.
- At each step, if it fails, is it clear what to do?

## 8. Write the plan

In plan.md's shape, starting from the agreed brief, under the rules
for the text.

## 9. Hand it over

Save the plan as a Markdown file beside its brief and give its full path. In the reply, give the summary, the phases
in a line each, the decisions and the open questions. Ask the decisions in one question, with the option the plan
assumes first.

The plan goes into a repository or a tracker only when the user asks. Then
follow the repository's own rules for where plans and status live
(`${CLAUDE_PLUGIN_ROOT}/engineering/docs.md` where it has none): in a repository that
tracks its work in a tracker outside it, the steps become items there and
no plan file is committed.

Don't start the first step. Name it, and the skill that fits it.
