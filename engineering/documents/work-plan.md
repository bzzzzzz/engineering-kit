# Work plan

What a work plan is, its shape, how it is agreed, where it lives and how it ends. Read it when writing or reviewing
one, along with the [rules for the text](README.md#rules-for-the-text). How the path, the stages and the work items
are worked out is in [planning-work.md](../planning-work.md).

- **It decides** the path from today to the designed thing in use: the stages, each a state worth stopping at, for
  the next stage the work items, each something one person or agent can own, and what the design's technologies
  take to obtain for the team that builds it.
- **It leaves out** what the system is: its components, their contracts and their technologies are its
  [technical design](technical-design.md), finished before the plan. It also leaves out how each work item
  is done, which is its owner's: a [spec](spec.md), a [plan](plan.md) or the build itself.
- **Its readers** are the owner, who decides whether this is the route, and then whoever takes a work item, who has
  seen none of the design's making.
- **It takes as given** the agreed technical design and its [brief](brief.md).

It is not a [plan](plan.md). A plan lays out every step of something understood, so that a person could start the
first one today. A work plan sits above that: it doesn't try to be complete, and it expects work to turn up that it
didn't name.

## The shape

Leave out a section that has nothing in it.

```markdown
# <Track>

<What is being built and why, in a few lines, with a link to [the brief](<track>-brief.md) and
[the technical design](<track>-architecture.md).>

## Path

<The route in a paragraph or a short list: the first thread that runs end to end and what is crude in it, the
threads that grow from it, where they join, and how it reaches its users.>

## Stages

### Stage 1: <what is true at its end, for whom>

Done when: <the check on the result in use>. Way back: <how users return to what they had>.

- [ ] 1. **<Work item, as what is true once it is done>.** Components: <the design's components it adds or changes,
  and how far>. Connects to: <what runs already, and where>. Builds on: <the design's sections it has to keep>.
  Out: <what it leaves>. Done when: <a check someone else can make>. Needs: <work items, what has to exist>.
  Not known: <facts the owner has to find out>. Size: <as effort.md says>.
- [ ] 2. ...

### Stage 2: <what is true at its end>

<A few lines: what it adds and what it rests on. No work items yet.>

## What has to exist

<Each thing the design needs that the team doesn't have today, such as a deployable, a runtime, a database, a
secret, a quota or an access: how it is obtained here, who can do it, what it waits for and for how long, the work
item that gets it and the one that needs it. With where each fact comes from.>

## Coverage

<A row for each component and contract of the design, and for each commitment and expected number it makes or
takes from the product design above it: the work item or the stage that delivers it, or "later" with the reason.
A row with neither is a gap.>

## Decisions

<Each choice about the route that could have gone another way, with the alternative and the reason. The ones that
are the owner's come first, marked.>

## Assumptions and dependencies

<Those the route rests on that the brief doesn't name: what must stay true around the work, and what it waits for.>

## Open questions

<Each one, and the work item that answers it.>
```

## How it is agreed

1. **The technical design first.** A work plan is started once its technical design is agreed and whole, and never
   changes it or adds to it. When planning or a work item shows the design is wrong or has a hole, the design
   changes first and is agreed again.
2. **The plan is approved whole, before a work item is handed to anyone.** The decisions that are the owner's are
   asked with it, the option the plan assumes first.
3. **Later changes.** A work item added inside a stage for work that turned up, or a change to a work item nobody
   has started, is made and said in a line. A change to what a stage delivers, to its check, to the order of the
   stages or to where threads join is the owner's: show what changes and why, and wait.
4. **At the end of a stage** the plan is read against what happened, the next stage is cut into work items, and the
   plan is approved again.

## Where it lives

Apart from the design: the design says what the thing is and changes rarely, the plan says where the work stands
and changes with every work item.

1. **Work tracked in the repository's own files:** the plan is the track's doc, `docs/dev/work/<track>.md`
   ([docs.md](../docs.md#worktrackmd)), with the technical design beside it in
   `<track>-architecture.md`, or under the plan as its Design section when it is short, the product design in
   `<track>-design.md` when there is one, and the brief in `<track>-brief.md`. A work item's box is ticked by the change that completes it.
2. **Work tracked outside the repository:** the plan is on the track's task there, each work item of the next stage
   a task of its own with its lines from the plan, and each later stage one task. No plan file is committed, and
   nothing committed names a task.
3. **Until it is approved:** a file outside the repository, beside the design, with its full path given to the owner.

## How it ends

When the last stage's check passes, the whole is read against the brief. What is missing is one more work item. The
track's doc then dissolves as [docs.md](../docs.md) says.
