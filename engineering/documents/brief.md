# Brief

What a brief holds, how it differs by the document it opens, how it is agreed, and where it lives. Read it before
writing any document that comes before code, along with the [rules for the text](README.md#rules-for-the-text) and
[discretion.md](../discretion.md), which says what its author may assume, must call out and must ask, and
[effort.md](../effort.md), which says how its size is judged.

- **It sets the stage:** the background and everything around the work that bears on it, so the reader starts where
  the author is.
- **It decides** what is being done, why, in what scope, on which assumptions and risks, and roughly how.
- **It leaves out** everything the document after it works out: flows, commitments, rules, parts, pieces, steps, tests.
- **Its reader** is whoever has to agree: the owner always, and partners or the team where the work touches them. They
  know the field and the product around it, and have no context on this piece of work.

## What it answers

In this order, as prose that tells one story. A brief for a small change answers several of these in one paragraph,
without headings. A question with nothing to say is left out, except the first five and the accepted risks, which say
"none" when there are none.

1. **What are we doing?** One paragraph a reader new to this work understands: the thing, and its effect on the people
   around it. Where it sits in larger work, and the goal it serves, each linked.
2. **What is around it?** The stage, as facts: what exists today and how it works, who uses it, the sizes and
   constraints that bound the work, the initiatives running beside it and the earlier work it follows, and anything
   else that bears on it, each with its link. Everything relevant, and nothing that isn't: a fact earns its place when
   a later answer leans on it.
3. **Why?** What is wrong with today, with one concrete example the reader can check. Then why now, when something
   waits on it.
4. **In what scope?** The goal, long-term and short-term when they differ, since the short-term one often decides what
   comes first. What is in. What is **out of scope**: for now, with what would bring it, and for good.
5. **Roughly how?** The approach in a few sentences, enough to see its shape, and its size with the reason in a line
   ([effort.md](../effort.md#the-sizes)): what it builds on, what
   changes, the main alternative and why not that one. Where it departs from a larger design: what that one does, what
   this does instead, and why.
6. **On what assumptions and dependencies?** An assumption could be wrong: say how and when it is checked, and what
   changes if it fails. A dependency is work or access from outside: say what, and what waits for it.
7. **Which risks are accepted?** Numbered. Each is a danger the approach takes on purpose: what could go wrong, why
   it's worth taking, and what limits it or would make us change course. Something left out of scope is not a risk.
   Only the owner accepts one: a risk you see is proposed to them, and written in when they say so.
8. **What does it give, and how will we know it worked?** What each kind of user gets, in their terms, and what it
   isn't. Then how success is seen, in the form the table below gives.

**An extra section** is added only for something the readers must agree on now, because it changes the scope, the cost
or what a partner has to build: a key workflow, an idea, an implementation choice. It opens with why it matters to
them, and stays at the level of what and why.

**No team is named as owning the work.** The brief names roles. Who does what belongs in the tracker and the
conversation. What exists today may say who runs it, when the reader needs that.

## By the document it opens

The questions are the same everywhere. The scope they are asked about isn't.

| Opens | Asked about | What matters most | How we know it worked |
| --- | --- | --- | --- |
| [Design](design.md) | A product or a part of one | Who it's for, the problem, what it isn't. The terms the reader needs, defined | One to three measures, each with today's number or when the baseline is taken |
| [Technical design](technical-design.md), where the product stays as it is | A system or a part of one | What behaviour stays, with the docs that hold it; why the shape has to change; what is fixed | The expectations it must keep or move, with their numbers |
| [Spec](spec.md) | A change to one product, in one pull request or several | The approach and what is out | What is true once the last piece is in |
| [Implementation instructions](implementation-instructions.md), with no spec between | One small pull request | The problem as understood, what is in and out, the approach. Often a few paragraphs | What the owner can check |
| [Plan](plan.md) | An operation, across code, setup and environments | What must keep working meanwhile, the assumptions, what can't be undone | A checkable end state |

**Under something already agreed,** the brief links to it for the why and says only what is its own: this scope, these
assumptions, this approach.

## How it is agreed

1. **The owner reads the text and says yes to it.** Answering the questions that came with it isn't a yes, and neither
   is silence. Put the answers in, say what changed, and ask again.
2. **What to look for is said with it,** as [discretion.md](../discretion.md) sorts it: the questions that had to be
   asked, then the calls you made and the assumptions behind them, most consequential first, and the scope lines
   someone could read differently. Numbered, each with your recommendation, so the owner can answer by number.
3. **Then the document is started,** and not before.
4. **Agreed once is enough.** A brief agreed earlier is taken as given. So is a piece of an agreed design or spec: its
   entry there, with the brief above it, is its brief.
5. **A brief that came with the work counts.** When the task's definition and the project's context already answer
   the questions above, that is the brief, and the owner has agreed to it by giving the work. No new one is written
   or reviewed: say in a line what you are taking as the brief, and go on. When some answers are missing, ask only
   for those, and write down the ones you got.
6. **When the work shows it is wrong,** stop, change the brief, and get a yes to the change before going on. A detail
   that changes no answer above is the document's own.
7. **With nobody in the session,** a brief that had to be written is put where the owner can answer, such as the task
   it belongs to, and the work stops there. Where there is no such place, the brief is the result of the session.

## Where it lives

A file of its own, never a section of the document it opens, so it can be read, commented on and agreed by itself.

| Opens | The file |
| --- | --- |
| A design | `<name>-brief.md` in the `work/` folder where the design goes ([docs.md](../docs.md#worktrackmd)) |
| A spec | Outside the repository while it is agreed. Once the spec is approved, where the spec is recorded: `<track>-brief.md` beside it in `work/`, or a comment on its task |
| A plan, or a change that needs no spec | `<name>-brief.md` beside the document, outside the repository. Where the work is a task in a tracker, a comment on it too |

**It stays as long as it's needed.** Agreement with a team or partners can take weeks, and a brief may be all that was
asked for. It is never deleted because no document followed: it goes with the document it opened, once that is built,
or when the owner drops it. That it waits for agreement is never written in the brief: the tracker's line, the task or
the pull request says it.
