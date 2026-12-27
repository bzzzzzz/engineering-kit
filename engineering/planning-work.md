# Planning the work

How to get from an agreed technical design to the thing built and in use: the path of working states, its stages,
and the work items someone else can take. Read it when a technical design is agreed and the work is more than one
person or session carries in one go, and when reviewing such a plan. The plan's shape as a document is in
[documents/work-plan.md](documents/work-plan.md). How the owner of one work item cuts it into pull requests is in
[pieces.md](pieces.md).

## What a plan is for

A technical design says which components the system is made of and how they fit. It doesn't say how to get there,
and the obvious way is the wrong one: build each component on its own and join them at the end. Then the first time
anything works is the last step, every wrong guess about how the components fit is found when it costs the most, and
nobody gets anything until everything is done.

The plan picks another route. A few components, thin, work together end to end early, connected by hand where they
have to be, and every addition after that makes them do more. At any point there is a working thing, and what is
left is to grow it.

The plan also hands the work over. The people and agents who do the work were not in the design, so each part of the
route is given to them as something they can own: a result to reach, the components it is made of, where it
connects, and how to tell it is done.

And the plan is real. A design says "a new service with its own database" in one line. For the team that builds it,
that line is an afternoon or a quarter, depending on how a service, a database and its secrets are obtained where
they work. The plan puts the design into that team's reality.

## Before planning: the technical design is done

The plan is made of the design's components, so they have to be defined, and right, before the plan starts. Work
that doesn't exist yet can't be measured or tried, and a plan made around a hole in the design leads nowhere.

1. **The plan builds on a technical design,** agreed: the components, what crosses between them, and the
   technologies used and how ([documents/design.md](documents/design.md#a-technical-design)). For a shape that fits
   in one read, that is a Design section as a [spec](documents/spec.md) has one. A product design alone is not
   enough: it says what the product does for its users, and the components that do it are still to be defined.
   Defining them is design work, done and agreed first.
2. **It answers these,** or the plan doesn't start:
   - the components, the job of each, and which are new, changed or removed;
   - what each component is for: the behaviour or the value it carries, alone or together with others;
   - what crosses between them: the contracts and the stored data;
   - the technologies each one uses, and how: where it runs, what it stores in, what it calls;
   - what exists today, and what of it stays, changes or goes;
   - which choices are costly to reverse, and which mechanisms nobody has seen work;
   - what is true when the whole is done, and how that is checked.
3. **A hole is filled first, in the design.** A small one is written into it and agreed. A large one goes back to
   the design's own method. The owner hears which it is and why. No part of the design is left for a work item to
   decide later.
4. **A question only building can answer is the exception.** It becomes the first work item: the smallest build that
   answers it. The plan says what changes after it for each answer, and the design is corrected with the answer.

## In the reality of those who build it

The design names technologies. The plan finds out what each of them takes for this team, in this organization, now.

5. **List what the design needs that isn't there today:** a new deployable, a place for it to run, a database, a
   queue, secrets, a quota, a domain, a pipeline, an account with a vendor, access to someone else's system or
   data.
6. **For each, find how it is really obtained here.** In one place a new deployable is a few files in the
   repository. In another it is a request for a runtime, a quota review, a security sign-off and a secret issued by
   another team. Look at how the last one was added, read the organization's own guides, and ask the owner where
   that doesn't say. For each: what has to be done, who can do it, what it waits for and for how long.
   [effort.md](effort.md#who-has-to-be-involved) says how to find out, and that a ticket, an approval or a wait is
   written down only once it is confirmed to apply.
7. **What it takes shapes the path.** Something that takes weeks to get is asked for at the start, and the first
   thread runs on what the team already has where it can: an existing service, an existing store. The plan then
   says when the thread moves to its designed home. Where the cost of a technology turns out far above what the
   design assumed, that goes to the owner as a question about the design, before the plan.
8. **Getting it is work in the plan.** Each of these is a work item, or a named wait of one, with its owner and its
   check. None is assumed to be there when the code needs it.

## The path

9. **Plan working states, not a list of components.** Each step of the path is a state of the whole in which more
   works than before. A work item says which components it adds or changes, and what they do together once it is
   done. One named after a component alone ("build the storage layer") is the sign of a plan by parts: say what
   works once it is done, and for whom.
10. **Connect first, by hand.** The first stage makes the thinnest thread run from one end to the other, on the
    real stack, deployed the way it will be. It may be crude: one case, a fixed value where a lookup will be, a step
    a person does where a job will run. It may not be disconnected. Where there is a common case and a rarer one,
    the thread is the common one, or the plan says why not.
11. **Every work item grows the connected whole.** After it, something more can be used, shown or measured. Nothing
    is built to be wired in later. Preparation that changes nothing anyone can see belongs inside the work item
    that needs it; when it is big enough to have its own owner, it names the work item it serves and comes right
    before it.
12. **Threads may grow side by side.** Work can run in several threads at once, when each of them is connected end
    to end on its own and gains value on its own.
13. **Threads join early, while they are thin.** A join is a work item, with an owner and a check, and it joins two
    things that already work, never two halves. Two threads that can't be joined until both are finished are one
    thread cut the wrong way.
14. **The path never ends on a join.** A plan whose last step makes everything fit together is redone. After the
    last join comes the work that connection makes possible: widening what it covers, then taking it to its users,
    a few first, then more, then all.
15. **Unknowns and costly choices come early.** The work item that builds on a schema, a stored format or an
    interface others depend on comes first and small, while changing the design is cheap. So does the one that
    proves an unproven mechanism.
16. **What exists keeps working until the new way is proven.** The new path is built beside the old, proven where a
    failure is cheap, and real use moves over least critical first. While both run, the plan says which one does
    what and how they stay out of each other's way, and how existing users and their data move over. The switch is
    small and can be undone. Removal is last.
17. **Long waits start first.** A request to other people, an access, an approval, found by rule 6: it goes out at
    the beginning, so the wait runs beside the work.

An example of rule 9. The design is for importing bank statements into a bookkeeping product, with four components:
a parser per bank, a matcher that pairs lines with invoices, storage, and a review screen.

- A plan by parts: build storage, build the parsers, build the matcher, build the screen, connect them. Nothing
  works until the fifth step.
- A plan by working states: one bank's file, uploaded by hand, shows up as a list of unmatched lines (the first
  parser, storage and the screen, each thin). Then lines with an exact amount and reference are matched (the
  matcher, one rule). Then a second bank, in a second thread, joined as soon as its first file parses. Then near
  matches with a review step. Then a first group of customers, then everyone. Every step can be used, and all four
  components exist after the second.

## Stages

A stage is a state worth stopping at: if the work ended there, what is built would be whole and of use.

18. **A stage is named by what is true at its end,** for the people it is for. "The second bank" is a heading;
    "customers of either bank import their statements" is a stage.
19. **It is done when its check passes,** not when its work items are ticked. The check looks at the result in use:
    who used it, for how long, what was measured against the numbers the design promises, and what the design left
    open on purpose, read against what happened. Making that check is work of the stage.
20. **Each stage has a way back:** how its users return to what they had, and what stops or undoes what the product
    does on its own. What a stage's users depend on gets its stop in that stage.
21. **Detection and escape come before enforcement.** Whatever makes something required or blocking, or acts on
    other people's work without asking, comes after the alerts that would show it failing and the way to override
    it.
22. **Checks, deployment and measuring are part of the first stage,** not a stage of their own at the end.
23. **Only the next stage is cut into work items.** The stages after it are an outline, a few lines each: what is
    true at the end, and what it rests on. A detailed plan for work two stages away is stale before it is read.
    The design is whole all the same: an outline leaves the work open, never the components.

## Work items

A work item is a piece of the path that one person or agent is responsible for. It may take one pull request or a
hundred. It is complete, in that a state of the whole is true once it is done; isolated, in that it can be done
without the work items beside it; and defined well enough to be taken by someone who was not in the design.

24. **It fixes the outside and leaves the doing to its owner.** Defining a work item fully is doing it. The plan
    says:
    - **the result:** what is true of the working whole once it is done, and who can tell;
    - **the components:** which ones of the design it adds or changes, and how far: thin, one case, in full;
    - **where it connects:** what already runs that it plugs into, and at which point;
    - **what it builds on:** the contracts, technologies and choices of the design it has to keep, with the sections
      that hold them;
    - **what is out,** where the owner might think it in;
    - **the check:** one that someone other than the owner can make;
    - **what it needs:** the work items before it, what has to exist first by rule 8, and any work outside this
      plan it waits for, named with what it needs from it;
    - **what is not known:** facts still to be found, named and left open. Never a choice the design should have
      made.
25. **Stop defining when the next answer would change nothing outside it:** no other work item, no order, no check.
    Whatever is past that point is the owner's work, and writing it down takes the owner's judgement away before
    they have looked.
26. **The owner decides how it is done, never what the system is.** The components, their contracts and their
    technologies are the design's, and are settled before the work item is handed over. The owner's part is the
    doing: the code inside a component, the order of the changes, the pull requests ([pieces.md](pieces.md)), the
    steps of a rollout ([documents/plan.md](documents/plan.md)). When the doing shows that the design is wrong or
    silent, the owner stops and takes it back to the design. It is not decided inside the work item, and a work
    item is never a place to put design that was skipped.
27. **Its size is said as [effort.md](effort.md) says,** by what it asks of people, with what rule 6 found, and only
    where it can be judged.

Three tests for a work item:

- Someone who has the work item and the documents it names can start, and can tell when they are done, without
  asking the designer and without designing anything the system depends on.
- Two able owners would write different code and deliver the same outside.
- The work items beside it can go on without knowing how this one is done.

## The plan is not complete, and says so

28. **The work items are the work known today.** Things turn up: a neighbour changes, a mechanism behaves another
    way, a first user does the unexpected. That work is added as work items when it is found. A stage whose work
    items are all done and whose check doesn't pass is not done.
29. **The plan is read again at the end of each stage,** against what happened and what changed around it. The next
    stage is cut into work items then, and the outline after it is corrected.
30. **The plan holds what several owners have to agree on:** the order, the joins, the checks, what has to exist.
    It doesn't try to hold every step of the doing. That it is incomplete is true of the work, not of the design.

## Checking a plan

Before it is shown, walk it once as each of its readers.

- **As a user,** stage by stage and work item by work item: after this one, what can I do that I couldn't? An
  answer of "nothing yet" needs a reason from rule 11.
- **As the owner of each work item:** the three tests above.
- **As the reviewer of the design:** every component and contract of the design is reached by a work item or a
  stage, and no work item builds something the design doesn't have.
- **As someone on the team that builds it:** everything the design needs that isn't there today has a work item or
  a named wait, with how it is obtained here as found, not as assumed.
- **Where does it first work end to end?** In the first stage. If it is later, the first stage is too wide or is
  cut by parts.
- **What is the last step?** Reach or removal. If it is a join, rule 14.
- **Could two work items be one,** and is there one the design doesn't need?
