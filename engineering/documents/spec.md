# Spec

What a spec is, its shape, how it is agreed, where it lives and how it ends. Read it when writing or reviewing one,
along with the [rules for the text](README.md#rules-for-the-text). How to cut the pieces is in
[pieces.md](../pieces.md).

- **It decides** how a change is built, at the level its owner reviews: the small technical design of the change, the
  behaviour that matters, the decisions, and the pieces, each one pull request.
- **It leaves out** what the product should do, which is settled before it, and what the implementer needs to build
  a piece: the files, every edge case, the tests and the checks. Those are the piece's
  [implementation instructions](implementation-instructions.md).
- **Its reader** is the owner, who decides in one read whether to go ahead, and then the session that builds each
  piece, which has seen none of the conversation.
- **It takes as given** its agreed [brief](brief.md) and the product's docs.

A change of one pull request has a spec of one piece, and it is short: often the Design and the Decisions are all it
needs. A change of several has the pieces in order.

## The shape

Leave out a section that has nothing in it.

```markdown
# <What is built, as a phrase>

<Two or three sentences: what this builds, and in how many pieces when there are several. The why, the scope and the
approach are in [the brief](<name>-brief.md).>

## Design

<How it works when all of it is built. The parts that are new or change, and how they fit: the data and stored
formats, the interfaces between parts, the behaviour a user sees. Only what more than one piece depends on, or what
is costly to reverse. No code beyond a signature or a schema.>

## Pieces

1. **<Piece, as what is true once it is merged>.** <What it changes and where, in a few lines.> Shipped alone: <what
   a user and a caller see if the product is released right after it>. Done when: <the check an owner can make>.
   Needs: <earlier pieces>.
2. ...

## Decisions

<Each call made by assumption: the option chosen and why, and what changes if the owner picks another. The ones that
are the owner's to make come first, marked.>

## Out of scope

<Only what was cut since the brief was agreed.>

## Ideas

<Follow-ups and neighbouring ideas, a line each.>
```

Give the next piece enough detail to start on, and the later ones a few lines each. They will be read again when their
turn comes, knowing more.

Before showing it, walk the spec once as the reviewer of each piece: does the piece have everything it needs from the
ones before, could the product be released right after it with nothing broken and nothing half done on show, could two
pieces be one, is there a piece the request doesn't need.

## How it is agreed

1. **The brief first,** as [brief.md](brief.md) says.
2. **A spec of several pieces is approved whole, before anything is built.** The decisions that are the owner's are
   asked with it, the option the spec assumes first.
3. **A spec of one piece is shown, and the work goes on.** The brief was agreed, so the owner is given the spec's path
   and a few lines on it, and asked only the decisions that are theirs. They can stop it there, and review it whenever
   they ask.
4. **Later changes.** A change inside a piece that hasn't started is made and said in a line. A change to the design,
   to what a piece delivers, or to the number or order of the pieces is the owner's: show what changes and why, and
   wait.

## Where it lives

A spec of one piece is a file outside the repository, beside its brief, and isn't kept: once the change is merged,
the code, its tests and the pull request's description say what lasts.

A spec of several pieces goes where the next session will find it, since the next piece is usually built by one that
has seen none of this.

1. **Work tracked in the repository's own files:** the spec is the track's doc, `docs/dev/work/<track>.md`
   ([docs.md](../docs.md#worktrackmd)), with its brief beside it. Pieces is the track's Progress list, a box per
   piece; the other sections keep their headings. Both files go in with the first piece's pull request, and each
   piece's pull request ticks its own box.
2. **Work that is a task in a tracker outside the repository:** the brief and the approved spec are comments on the
   task, and each piece is a step of it, with its lines from the spec. No file in the repository: the change is over
   in a few pull requests, and its spec is read only together with its pieces.
3. **Neither:** files outside the repository, with their full paths given to the owner.

Nothing committed names a tracker item, and no code comment says "piece 2 of 5": the repository has to read without
the plan.

## How it ends

When the last piece is accepted, the whole is checked against the brief and each "Done when"; something missing is one
more piece. The track's doc and its brief dissolve in the last piece's pull request, as [docs.md](../docs.md) says,
and the Ideas are handed over, so each becomes a task or a note or is dropped.
