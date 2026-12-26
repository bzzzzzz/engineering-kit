# Plan

What a plan is, how its work is sorted and ordered, its shape, how it is agreed and where it lives. Read it when
writing or reviewing one, along with the [rules for the text](README.md#rules-for-the-text) and
[effort.md](../effort.md).

- **It decides** how something understood gets done when it takes several steps across code, setup and operations,
  such as a migration, an adoption or a rollout: what changes, what is set up, what is run, in what order, and how
  each step is checked and undone.
- **It leaves out** what to build and for whom, which is a [design](design.md), and how each code change is written
  inside, which is its [implementation instructions](implementation-instructions.md). Its code changes are pieces,
  as in a [spec](spec.md): a plan is a spec plus what happens outside the code.
- **Its reader** is the person who has to do it, and could start the first step today.
- **It takes as given** its agreed [brief](brief.md).

## The work

Sort what closes the gap into three kinds:

- **Changes:** edits to code, config, build or pipeline definitions, by
  repository. Each is a piece, one pull request that ships alone, cut as
  [pieces.md](../pieces.md) says. Where several of them share a shape worth
  agreeing, the plan has a Design section for it, as a spec does.
- **Setup:** things that have to exist outside the code before a step can
  run: access, accounts, resources, quotas, secrets, registrations,
  approvals. Each with who can do it and how long it takes, as found:
  [effort.md](../effort.md#who-has-to-be-involved) says how to find out, and
  that a step the owner can take themselves is not a request to anyone.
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

## The shape

Paths, commands and names where they save the reader a search; no code beyond a line or two. Leave out a section
that has nothing in it.

```markdown
# <Goal, as a phrase>

<Two or three sentences: what this achieves, and its size with the reason in a line. The
why, the scope and the approach are in [the brief](<name>-brief.md).>

## Today and target

<The aspects that change, each as today → target. A table when there are
more than three. One line on what stays as it is.>

## Design

<Only when the code changes share a shape worth agreeing: as in a spec.>

## What changes in the code

<By repository: each piece, a line or two, with what a user and a caller see once it ships alone.>

## What has to be set up

<Each item: what, who can do it, how long it takes, which step needs it.>

## Steps

### Phase 1: <what is true at the end of it>

1. **<Step>.** <What is done and where.> Needs: <steps or setup>. Done
   when: <the check>. Undo: <how>.

## Decisions

<Choices that are the reader's to make, each with the options, the one the
plan assumes and why, and what changes if they pick another.>

## Assumptions and dependencies

<Those met since the brief was agreed.>

## Open questions

<Each one, who is likely to know, and the step that answers it.>

## Out of scope

<Only what was cut since the brief was agreed.>

## Sources

<What the plan rests on: precedents, guides, the files that show today's
state.>
```


## How it is agreed

The brief first, as [brief.md](brief.md) says. Then the plan is handed over with its decisions asked in one question,
the option the plan assumes first. Nothing in it is started.

## Where it lives

A file outside the repository, beside its brief, with its path given to the owner. It goes into a repository or a
tracker only when the owner asks, by that repository's rules for where plans and status live
([docs.md](../docs.md)): where work is tracked outside the repository, the steps become items there and no plan file
is committed.
