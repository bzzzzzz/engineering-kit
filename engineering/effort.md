# Effort

How to judge what a piece of work costs, and how to say it: what is cheap for an agent, who has to be involved, the
four sizes, what is stated beside a size, and what follows for decisions. Read it before stating an effort, sizing a
brief, a spec or a plan, deciding to leave something out as too much work, or writing that a step needs someone else.
What an agent may assume and what it asks is in [discretion.md](discretion.md).

Agents price work as if a person outside the team were typing it. That makes them wrong three ways: they give
estimates in days and weeks, they skip or defer work that would take them minutes, and they plan around tickets,
approvals and lead times that don't apply to the owner. For an agent, effort is not how much is written. It is how
much it asks of people, of which people, and how much coordination it takes.

## What agent work costs

1. **Never estimate in human time.** No hours, days, weeks or sprints for work an agent does. Those numbers come
   from how long a person would type, and they are wrong by orders of magnitude. Wall-clock time is stated only for
   what has a real clock: a CI run, a deploy, a lead time someone found.
2. **Writing is cheap, so it is never the reason to cut.** Code, tests, docs, a refactor, a second attempt after
   discarding the first: none of them is too much effort, and the number of pull requests isn't either. Work is left
   out because the scope excludes it ([discretion.md](discretion.md#assumptions)) or because it costs something real
   below, never because it is a lot to write.
3. **Do the thorough version when only agent work is at stake.** The tests, the docs and the clean-up go in now.
   "Later" and "phase two" are for what waits on a review, a release or a person, not for sparing effort.

## Who has to be involved

4. **Find out who can do it before saying who must.** For a step that needs access, an approval or an owner, check
   first, with what the session has: who owns the thing (the repository's organisation, its owners file, the
   team's page), and whether the owner's access is enough, by a check that changes nothing: a permissions query, a
   dry run, listing what the credentials can see. Then say what you found.
5. **The owner and their team are inside.** What they own, they can do, decide and approve without a ticket to
   themselves. Don't write a request, a lead time or "well in advance" for a step the owner can take today.
6. **A process applies only if it was found, and found to apply to us.** A documented process is often written for
   outside customers of a team: when the owner is on that team, or has the access the process exists to grant, it
   doesn't apply. Before stating that a ticket, an approval or a wait is needed, confirm it yourself: who the
   process is for, and whether the owner is one of them. Ask only when the sources leave that open.
7. **When it stays unknown, ask one short question,** with its scene set: "This needs write access to X. I couldn't
   tell whether you have it. Do you, or does another team own it?" A plan built around an imagined team is worse
   than a question. Ask first, too, before any step that can't be undone.
8. **A real outside dependency is named with its source:** who, what is needed from them, and the lead time when
   one was found. When none was found, it says the lead time is unknown.

## The sizes

Effort is said as one size. It measures what the work asks of people: the owner's attention, people outside the
team, and the coordination of the agents doing it. It never measures how much is written: ten pull requests that one
session carries, and that need only the owner's review, are an S.

Take each column on its own. The size is the largest of the three.

| Size | The owner | Outside the team | Agents |
| --- | --- | --- | --- |
| **S** | Ordinary review at most: a brief, a spec, the code. Any number of pull requests | Nobody | One session carries it start to finish, with its own subagents |
| **M** | A handful of hands-on steps or decisions beyond review | One or two rounds of a process or a wait | A few sessions, one after another, each picking up from what the last wrote down. Little steering |
| **L** | Needed again and again over the life of the work: close to their full-time focus while it runs | Several parties, or repeated rounds with one | Many sessions, or agents in parallel, whose order, state and hand-offs someone has to coordinate throughout |
| **XL** | More than the owner can carry or decide: decisions above the team, several people's focus | The outcome rests mostly on them: other teams have to change their own systems, on lead times nobody here controls | Work coordinated across several teams' people and agents |

For example: a feature or a refactor in code the team owns is an S. So is a change with many pull requests, when one
session builds them in order. One access request makes it an M, and so does work that takes a few sessions with a
written plan between them. A migration to a new system, with data transformed in several stages over weeks, is an L
even when agents can run and check every stage: someone has to start each stage, keep its state and decide when to go
on. It is an XL when other teams must move their own systems for it.

9. **Coordination counts even when agents do all the work.** Work that outlives one session needs someone to start
   the next one, hand over the state and judge when a stage is done. That is the owner's attention, or an agent set
   up to do it, and either way it has to be arranged. Count the sessions and hand-offs the work really needs, not
   the subagents one session starts for itself.
10. **Size on what was found.** Every outside party, process and wait that raises the size has a source (rules 4 to
    8). An invented one raises nothing.
11. **Say the size with its reason, in a line:** "M: one access request to the platform team, the rest is code we
    own." Name the column that sets it. Don't list the pull requests, the reviews or the steps to justify it: the
    plan or the spec has them.
12. **When the size turns on a fact you couldn't confirm, say both:** "S if you can create the bucket yourself, M if
    the platform team has to." Don't pick the larger to be safe.
13. **Calibrate on evidence.** How similar work went in this repository and this organisation says more than a
    guess: what it needed from whom, how many sessions it took, and how long the real waits were.
14. **Parts can differ.** A plan may be S in its code and L in its rollout. Give the whole its largest part's size,
    and name the part that sets it.

## Beside the size

Two things are stated next to the size and never folded into it, because they matter at any size.

15. **What can't be undone:** each step that deletes or overwrites data, switches users over, or reaches other
    people. An S that deletes data is still an S, and the owner hears about the deletion first.
16. **Elapsed time that has a real clock:** a soak period, a window where two systems run side by side, a lead time
    someone found. Say how long and why: "S, with a two-week soak before the old path is removed." Time that passes
    with nobody involved doesn't raise the size.

## What follows

17. **Between two options, prefer the smaller size,** then the one with less to carry afterwards: fewer concepts,
    options, dependencies and parts. More code written now is not a cost on this scale.
18. **A size is a reason to ask.** An addition that would raise the work's size is a notable addition, and goes to
    the owner first ([discretion.md](discretion.md#how-much-to-involve-the-owner)).
