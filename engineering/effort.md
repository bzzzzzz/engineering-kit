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
   what has a real clock: a CI run, a deploy, a soak period, a lead time someone found.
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
agent builds from one written plan, and that need only the owner's review, are an S.

Take each column on its own. The size is the largest of the three.

| Size | The owner | Outside the team | Agents |
| --- | --- | --- | --- |
| **S** | Ordinary review at most: a brief, a spec, the code. Any number of pull requests | Nobody | Handed over once: one written plan, such as a brief or a spec, is enough to run it to the end, with no decision in between. One session, or several that pick up from the plan |
| **M** | A handful of hands-on steps or decisions beyond review | One or two rounds of a process or a wait | Handed over a few times: sessions pick up from written state, and a few times someone restarts the work or settles what the plan left open. Nobody has to judge each stage |
| **L** | Needed again and again over the life of the work: close to their full-time focus while it runs | Several parties, or repeated rounds with one | Coordinated throughout: for most of the work's life, someone has to judge each stage before the next begins, and keep the order, the state and the hand-offs of many sessions or parallel agents |
| **XL** | More than the owner can carry or decide: decisions above the team, several people's focus | The outcome rests mostly on them: other teams have to change their own systems, on lead times nobody here controls | Work coordinated across several teams' people and agents |

For example: a feature or a refactor in code the team owns is an S. So is a change with many pull requests, when they
are built in order from one spec. One access request makes it an M, by the outside column, and so does work the
owner has to restart or redirect a few times, by the agents column. A migration to a new system, with data
transformed in several stages over weeks, is an L by the agents column, even when agents can run and check every
stage and the owner's own time is small: someone has to judge each stage, keep its state and decide when to go on.
It is an XL when other teams must move their own systems for it.

9. **Coordination counts even when agents do all the work.** Judge it by what can be known up front: can the work be
   handed over in one written plan and run to the end without a decision in between? Then it is an S, however many
   sessions pick it up. Each point where someone has to restart it, settle something or judge a stage before the
   next begins is coordination: the owner's attention, or an agent set up to do it, and either way it has to be
   arranged. The subagents a session starts for itself don't count.
10. **Review and go-aheads don't raise the size.** Reviewing the brief, the spec and the code is ordinary at any
    number of pull requests, and so is the yes the owner gives before a step that can't be undone. When the reviews
    are many, say so beside the size: "S, about two dozen pull requests to review."
11. **A small follow-up doesn't raise it either.** One step that is already defined and happens later, such as
    removing the old path after a soak, is stated beside the size. Work that has to be picked up and thought through
    again is a hand-over, and counts.
12. **Size on what was found.** Every outside party, process and wait that raises the size has a source (rules 4 to
    8). An invented one raises nothing.
13. **Say the size with its reason, in a line:** "M: one access request to the platform team, the rest is code we
    own." Name the column that sets it, unless all three agree. Don't list the pull requests, the reviews or the steps
    to justify it: the plan or the spec has them.
14. **When the size turns on a fact you couldn't confirm, say both:** "S if you can create the bucket yourself, M if
    the platform team has to." Don't pick the larger to be safe. With the owner in the session, ask the one question
    that settles it (rule 7) and give one size; give both only when nobody can answer.
15. **Calibrate on evidence.** How similar work went in this repository and this organisation says more than a
    guess: what it needed from whom, how many sessions it took, and how long the real waits were.
16. **Parts can differ.** A plan may be S in its code and L in its rollout. Give the whole its largest part's size,
    and name the part that sets it.

## Beside the size

Three things are stated next to the size and never folded into it, because they matter at any size.

17. **What can't be undone:** each step that deletes or overwrites data, switches users over, or reaches other
    people. An S that deletes data is still an S, and the owner hears about the deletion first.
18. **Elapsed time that has a real clock:** a soak period, a window where two systems run side by side, a lead time
    someone found. Say how long and why: "S, with a two-week soak before the old path is removed." Time that passes
    with nobody involved doesn't raise the size.
19. **What rules 10 and 11 name:** a large number of reviews, and a small step that comes later.

## What follows

20. **Between two options, prefer the smaller size,** then the one with less to carry afterwards: fewer concepts,
    options, dependencies and parts. More code written now is not a cost on this scale.
21. **A size is a reason to ask.** An addition that would raise the work's size is a notable addition, and goes to
    the owner first ([discretion.md](discretion.md#how-much-to-involve-the-owner)).
