# Documents written before code

Which document to write before the code, the brief every one of them starts from, and the rules their text follows.
Read it when deciding what to write, then read [brief.md](brief.md) and the file of the document itself. The docs a
repository keeps for good are in [docs.md](../docs.md).

## Which one

A **design** says what something should be. A **spec** says how the code changes. A **plan** says how an operation is
carried out. Which one fits depends on what is still open:

| What is open | Size | Document |
| --- | --- | --- |
| What it should be | A product, a feature area, a new surface | [Design](design.md), in full, short or scoped |
| How to build it | Several pull requests | [Change spec](change-spec.md) |
| How to build it | One pull request | [Implementation spec](implementation-spec.md) |
| How to carry it out | A migration, an adoption, a rollout: code, setup and operations | [Solution plan](solution-plan.md) |

## The brief comes first

Most of what goes wrong in a document, and in the work after it, goes wrong before its first page: the wrong problem,
the wrong scope, an assumption nobody said out loud. It costs a paragraph to fix there and a rewrite later. So every
document starts as a [brief](brief.md), a file of its own that says what, why, in what scope, on what assumptions and
roughly how.

1. **The brief is agreed before the document is started.** The owner says yes to its text, in words. Until then
   nothing of the document is drafted, not even to save time.
2. **It takes as many rounds as it needs.** This is the cheapest place to change anything, so don't hurry the owner
   past it.
3. **The document takes the brief as given** and doesn't repeat it: it links to it and goes on from there. When the
   work shows the brief is wrong, the brief changes first and is agreed again.

## Rules for the text

They bind every document, the brief included.

1. **Written for a capable reader with no context.** Someone who works at this level and knows the field, but has never
   heard of this problem. Explain the problem, never the trade.
2. **As long as its purpose needs.** No page limit and no target. Every sentence helps the reader understand or
   decide; one that doesn't goes, and so does what is said twice.
3. **It flows.** Each part leads to the next, the main point of a part comes first, and the words are plain. Prose
   where there is a story to follow, a list or a table where the reader looks things up. The `write-like-human`
   skill says how it should sound.
4. **It reads on its own,** together with its brief. Other docs are linked, never needed: a term taken from one is
   explained here at its first use, and a departure from one says what the other does. "As the levels above define"
   and "see the other design for" are rewritten.
5. **Every cause, goal and number has a source:** the owner, the repository or a doc the text links. One that has none
   is asked for, not written, however likely it seems.
6. **No bookkeeping in a finished document.** No status line, no reviewer findings, no tracker keys, and no word that
   only the method uses. A design being worked out says which steps are agreed until it's finished.
7. **A question is asked, not filed.** A call that is the owner's goes to them in the conversation. One left open is
   written as the default taken now, with what would reopen it. Only a solution plan lists open questions, each with
   the step that answers it.
8. **Examples.** A rule or format that two readers could read differently gets a short worked example, chosen so the
   readings give different results: distinct names for distinct things, and the plural case where there can be more
   than one.
9. **A promise says where it stops.** A guarantee a reader could stretch, such as "published" read as "deployed",
   says what it doesn't promise and which part or system that is left to.
10. **Numbers stay true.** After inserting a numbered point, renumber and fix every reference to it.
11. **Wrap prose to the repository's width,** and don't wrap tables.

## One name per section

The same thing has the same heading in every document:

| Heading | Holds |
| --- | --- |
| Out of scope | What a reader might expect and this doesn't do. In the brief; a document adds only what it cut later |
| Accepted risks | Dangers taken on purpose. In the brief |
| Assumptions and dependencies | What could be wrong, and what this waits for. In the brief; a document adds those it meets |
| Decisions | A choice that could have gone another way, with the alternative and the reason |
| Ideas | What this turned up and leaves for another time, a line each. Not commitments |

## The read before it's done

Read it front to back as rule 1's reader. At each term, ask whether it was explained before or at this point; at each
link, whether the sentence still stands without opening it; at each paragraph, what the reader would lose without it.
Then check that every relative link resolves.

## What each file here says

What the document decides and what it leaves to others, who reads it, what it takes as given, its shape, how it is
agreed, where it lives and how it ends. Skills say how the work goes, step by step, and point here for what the result
is. A shape or a rule about a document is changed here, never in a skill.
