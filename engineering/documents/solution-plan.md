# Solution plan

How to carry out something understood that takes several steps, such as a migration or a rollout. Read it when
writing or reviewing one.

## The work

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

## The shape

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
