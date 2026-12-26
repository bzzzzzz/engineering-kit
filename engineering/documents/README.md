# Documents written before code

Which document to write before the code, and the rules every one of them follows. Read it when deciding what to
write, then the file of the document itself. The docs a repository keeps are in [docs.md](../docs.md).

## Which one

A design is one of five documents written before code, and which one fits depends on what is still open:

| What is open | Size | What is written | Reviewed |
| --- | --- | --- | --- |
| What it should be | Each level needs its own review | A design: the seven steps | Step by step |
| What it should be | Short without losing what matters | A short design: the seven steps in one doc | Once |
| What it should be, within a scope the owner set | A project, stage 1 of about ten pieces | A scoped design: the whole doc in one pass | Once, then by the owner's remarks |
| How to build it | Several pull requests | A spec of the change and its pieces: a small technical design, then the order | Once |
| How to build it | One pull request | An implementation spec: the behaviour, the edge cases, the tests | Only its open calls |

The first three decide what the product does, and live in `work/` until built. The last two take that as given:
they decide how the code changes. A spec of pieces is kept where the work is tracked until the last piece is in,
and an implementation spec isn't kept at all.


## Rules for the text

1. **It reads on its own.** A reader who can open only this doc understands every section. Larger designs are
   linked, never needed: each term taken from one is defined here, and each departure says what the other design does.
   "As the levels above define", "see the other design for" and their kin are rewritten.
2. **No ownership of the work,** as [product.md](../design/product.md)'s Parts says. The doc names roles, such as the project
   team, an author or a listener, not the teams that will do the work or own a part, and a parts table has no owner
   column. Teams and people belong in the tracker and the conversation. What exists today may say who runs it, when that
   is a fact the reader needs.
3. **No bookkeeping.** No status line, no "agreed so far", no open questions, no reviewer findings, no tracker keys,
   and no word that only the method uses. Open for now becomes the defaults taken now, as the table above says.
4. **Every cause, goal and number has a source:** the owner, the repository or a doc the text links. One that has none
   is asked for, not written, however likely it seems.
5. **Numbers stay true.** After inserting a commitment, rule, scenario or piece, renumber and fix every reference to
   it, including the dependency line under the stages.
6. **Stages say how to stop.** Each stage has the way back, and where something is removed, what is safe to remove,
   when, and what still reads it.
7. **Examples.** A rule or format that two readers could read differently gets a short worked example, chosen so the
   readings give different results: distinct names for distinct things, and the plural case where there can be more
   than one.
8. **Choices left to users say their default.** Where the design lets its users choose, such as how to group things
   or where to put them, it says what happens by default and when to choose otherwise, or that it makes no
   recommendation and why.
9. **A promise says where it stops.** A guarantee a reader could stretch, such as "published" read as "deployed",
   says what it doesn't promise and which part or system that is left to.
10. **Wrap prose to the repository's width,** and don't wrap tables.

## The read before it's done

Read the doc front to back as someone who knows the field but not this work. At each term, ask whether it was
explained before or at this point; at each link, whether the sentence still stands without opening it; at each team
name, whether it says who does the work. Then check every relative link resolves.
