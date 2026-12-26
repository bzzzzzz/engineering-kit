# Change spec

A small technical design of a change that takes several pull requests, and the pieces in order. Read it when writing
or reviewing one. How to cut the pieces is in [pieces.md](../pieces.md).

```markdown
# <What is built, as a phrase>

<Three or four sentences: what this adds or changes and for whom, the
approach, how many pieces, and the main risk.>

## Design

<How it works when all of it is built. The parts that are new or change,
and how they fit: the data and stored formats, the interfaces between
parts, the behaviour a user sees. Only what more than one piece depends on,
or what is costly to reverse. No code beyond a signature or a schema.>

## Pieces

1. **<Piece, as what is true once it is merged>.** <What it changes and
   where, in a few lines.> Shipped alone: <what a user and a caller see if
   the product is released right after it>. Done when: <the check an owner
   can make>. Needs: <earlier pieces>.
2. ...

## Decisions

<Each call made by assumption: the option chosen and why, and what changes
if the owner picks another. The ones that are the owner's to make come
first, marked.>

## Left out

<What the request might be read to include and this doesn't build.>

## Later

<Follow-ups and neighbouring ideas, a line each.>
```

Give the next piece enough detail to start on, and the later ones a few
lines each. They will be read again when their turn comes, knowing more.

Before showing it, walk the spec once as the reviewer of each piece: does
the piece have everything it needs from the ones before, could the product
be released right after it with nothing broken and nothing half done on
show, could two pieces be one, is there a piece the request
doesn't need.
