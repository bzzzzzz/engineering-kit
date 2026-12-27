# Approaching a task

Which way to take a task, and the rules that hold on every way: the path by what the task asks for, what happens
before a change goes to review, and how work goes on when nobody is in the session. Read it when a task arrives and
no skill was named for it, and before handing a change to review. The skills are the procedures; this file says
which one fits, and what holds when none was used.

## Pick the path

Go by what the task asks for and by what is still open in it.

| The task | Path |
| --- | --- |
| A trivial change: a typo, a one-line fix, a copy change | Make it. No skill, no document |
| Building something one implementation loop can carry, also a whole feature with a new concept, screen or command | `/implement`. The default for building |
| Clear enough to build, in one product, but more than one pull request, and the shape is worth agreeing first | `/build-in-pieces` |
| Understood, but it reaches outside the code: a migration, an adoption, an upgrade, a rollout | `/plan-solution`. The plan is the result; its first step is not started with it |
| A technical design is agreed, and building it is more than one person or session carries in one go | `/plan-work`. The work plan is the result: the path, the stages and the work items. None is started with it |
| What to build and for whom is still open, and it is bigger than one change | `/design`; `/design-one-shot` when it is small and well bounded; `/design-brief` when only the agreement before a design is wanted |
| What it does is settled, and what the system is made of is open: its components, its technologies, how it replaces what runs today | `/design-architecture`; `/design-one-shot` when it is small and well bounded. The facts of how things are built and run here come before any choice |
| A change that is already written and too big to review | `/split-pr` |
| Somebody else's pull request to read or judge | `/review-pr` |

1. **When unsure between two, take the lighter one.** Each skill sizes the work at its start and says when another
   fits, so a light start corrects itself. A feature that is clear enough to build is not a design task, however
   new it is.
2. **A design or a plan nobody asked for is asked about first.** When building directly won't do, say why in two or
   three lines and what you would do instead, and go on with the answer
   ([discretion.md](discretion.md#how-much-to-involve-the-owner)). Moving between `/implement` and
   `/build-in-pieces` needs no such question: the spec is what the owner approves.
3. **Every path starts from a brief** that is agreed before the bigger document or the code
   ([documents/brief.md](documents/brief.md)). A task that came with everything a brief says has one already.
4. **What the task leaves open** is handled as [discretion.md](discretion.md) says, and its size is said as
   [effort.md](effort.md) says.

## Before a change goes to review

These hold whichever path was taken, and when no skill was used.

5. **Measure it.** Count the lines of production code and tests the change adds and removes, leaving out
   generated, vendored and lock files. When that is more than 900, or the change holds more than one thing a
   reviewer would judge separately, it is a candidate for `/split-pr`.
6. **Ask before splitting.** Small pull requests are for reviewers: they matter where other people have to review
   the change, and that is where to propose the split, with the size and the separate things it holds. Where the
   owner is the only reviewer, or the repository takes pushes straight to its default branch, splitting spends
   their time for nothing: say the size in a line and go on with the change whole, unless they ask. When it isn't
   clear who reviews, look first (the repository's settings, its owners file, how its last pull requests merged),
   then ask.
7. **A change to a user interface has an agreed mockup before it is built.** Each screen that changes, with a line
   or two on what changes and why. A change that only uses what is there already (an existing pattern, a
   component, an approved design) needs none. Where the repository's own instructions say when one is needed or
   where it goes, they decide.
8. **The checks are green before it is handed over.** After every push, and after an edit to the title or the
   description where a check reads them, wait for every check to finish and look at the result. A check that can
   only pass once a person approves is not waited for.
9. **Fix what fails, where it fails:** in the code for a build, a test or a lint, in the description for a check on
   it. Never skip, disable or weaken a check to make it pass.
10. **A failure the change didn't cause is rerun once:** an infrastructure error, a timeout, a test that fails the
    same way on the default branch. When it fails again, leave it and say in the hand-over which check it is and
    why the change isn't the cause.
11. **Work that comes out of the task is not lost.** What the task isn't complete without is done before the
    hand-over. What can wait becomes an item in the owner's tracker, or is named in the hand-over where there is
    none: with the owner in the session, they say yes to a new item first ([docs.md](docs.md)).

## With nobody in the session

A run that works a task unattended can't wait for an answer inside itself. The task and its tracker carry the work
from one run to the next.

12. **A document that waits for an answer ends the run.** A brief, a spec, a plan, a work plan or a mockup is published where
    the owner reviews it, with the request to review it, and the run stops there. Nothing it describes is built in
    the same run, not even the first piece.
13. **A call that is the owner's is a question of its own,** asked beside the review, with its choices. The
    document says what it assumes for each.
14. **The published document is the copy that counts.** A later run reads it and never rewrites it from memory.
    When what was agreed changes, a new version is published, so the latest one is always what holds.
15. **One piece per run.** The run builds the next piece, asks for its review and ends. The piece after it starts
    only once that review is a yes. Changes the owner asks for go on the same pull request. A piece that is
    approved and not merged yet is built on, on its branch, and its pull request says so.
16. **When a piece shows the spec is wrong,** a change to the design, to what a piece delivers or to the order goes
    back to the owner as a new version before anything more is built.
17. **The record of the work is on the task:** what was done, where it is, what was decided and what is left, so
    the next run can go on from the task alone. It names the documents and doesn't repeat them.

Rule 6 holds here as well: a run asks on the task before splitting, and goes on with whatever doesn't depend on
the answer.
