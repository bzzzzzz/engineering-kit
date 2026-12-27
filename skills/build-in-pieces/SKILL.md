---
name: build-in-pieces
description: >-
  Use when the user runs /build-in-pieces, or asks to build something that is
  clear enough to build but too big for one pull request: "this is too big
  for one PR, break it down and build it", "build this as several PRs, one
  at a time", "write a spec for this and build it in stages", "continue the
  pieces". Agrees a brief first (what, why, the scope, the approach), then
  writes a spec (a small design of the whole change, then
  the pieces in order, each one pull request), stops for the owner's
  approval, then builds one piece at a time with /implement and waits for
  each piece's review before starting the next. Not for deciding what a
  product should be (/design), for a migration or rollout with setup and
  operations (/plan-solution), for work that fits one pull request
  (/implement), or for cutting up a change that is already written
  (/split-pr).
argument-hint: "<what to build> | continue"
user-invocable: true
---

# Build in pieces

$ARGUMENTS

Some work is clear enough to build and still too big to build in one go.
Built as one pull request it is too big to review, and a wrong call in its
shape is found only when everything already stands on it. So agree what is
being built in a brief, then its shape in a spec, then build it one
piece at a time, with a review between the pieces.

What a brief and a spec are, their shapes, how each is agreed and
where each lives are in `${CLAUDE_PLUGIN_ROOT}/engineering/documents/`
(`brief.md`, `spec.md` and the rules for the text in its README), and
how to cut the pieces is in `${CLAUDE_PLUGIN_ROOT}/engineering/pieces.md`.
Read them in full before writing either.
Read `${CLAUDE_PLUGIN_ROOT}/engineering/discretion.md` too: it says what you decide
on your own, what you call out, and what you ask first, and how to ask.
Read `${CLAUDE_PLUGIN_ROOT}/engineering/effort.md` before sizing anything or
leaving it out as too much work.

This skill never does it all in one turn. A turn ends wherever the owner's
answer is needed: the brief waits for a yes, the spec waits for approval, a piece waits for review, a
change to the spec waits for a yes, or the last piece is in.

## Rules

- **The brief is agreed before the spec is written,** and nothing is built
  before the spec is approved. Not a first piece "to save time", not a spike
  that is meant to stay.
- **One piece at a time.** A piece is built, reviewed and accepted before
  the next one starts. What a review changes in one piece often changes the
  pieces after it.
- **Accepted means the owner approved the piece's review:** an approval in
  the tracker or on the pull request, or their word in the conversation.
  Merged is a separate state. The next piece waits for accepted, not for
  merged.
- **A piece is one pull request** to the default branch, or to the branch
  of the piece before it while that one is accepted but not merged. It
  passes every check on its own, and the product can be released and
  deployed right after it: nothing breaks, and nobody meets half-done work.
- **The approved spec is given.** A piece follows it. When building shows
  the spec is wrong, the spec changes first, in the open
  ([step 7](#7-between-pieces)).
- **Only what was asked.** The spec covers the request. A neighbouring idea
  is a line under Ideas.

## 1. Is it this size

Look at the request and the code far enough to size it. A session that
starts with "continue", or on work that already has an approved spec, goes
to [step 7](#7-between-pieces). A work item of an approved work plan
(`/plan-work`) that takes several pull requests belongs here: its lines in
the plan and the design it names are given, and they are its brief.

It belongs here when all of this holds:

- What to build and for whom is settled. The open calls are about how.
- It is code in one product. No access to request, nothing to roll out or
  cut over, no other team's move.
- It doesn't fit one reviewable pull request: more than about 900 changed
  lines of code and tests, or more than one thing a reviewer would want to
  judge separately.
- Something about its shape is worth agreeing before code is written: a
  data model, a stored format, an interface between parts, where a
  responsibility lives, the order in which things replace each other.
- It comes to about two to six pieces.

Otherwise say which skill fits, and stop. When nobody is there to answer,
as in an unattended run, go on with `/implement` yourself where that is the
one that fits, and ask the owner for the others.

- One pull request, even a large one with a single idea: `/implement`,
  which writes a spec of one piece.
- What to build is still undecided: `/design`.
- What the system is made of needs a review per level, or a technology
  has to be chosen for it: `/design-architecture`.
- Clear, but more than about six pieces: cut it into two or more parts of
  this size, name them, and write the spec for the first.
- Setup, a migration, a rollout or other teams are involved:
  `/plan-solution`.
- The change is already written and is too big: `/split-pr`.

When unsure between this and `/implement`, pick `/implement`: it takes the
first slice and names the rest.

## 2. Understand it

Read what `/implement` reads in its first step, for the whole change and not
for one slice: the project instructions and the docs they point to, the
engineering principles (the repository's, and `${CLAUDE_PLUGIN_ROOT}/engineering/`
where it has none), the code the change touches with its callers and tests,
and the code that already does something similar.

Read until you can say how the change works end to end and which calls in it
are costly to reverse. Stop there. How each piece is written inside is for
that piece's implementation instructions, later.

## 3. Agree the brief

Write the brief in brief.md's shape, for the whole change: what is built
and why, what is in and out of scope, the approach in a few sentences with
the main alternative, the assumptions, the risks for the owner to accept,
and what is true once the last piece is in. A few paragraphs. Save it as
`<name>-brief.md` in a directory outside the repository (the session's
scratchpad or a temporary directory).

Give the owner its full path and its whole text in the reply, with the
calls you made and the assumptions you are least sure of, numbered, your
recommendation first. Then stop. Where the work is a task in a tracker,
ask on the task, with the brief in the question.

Go on only when the owner says yes to the text, as brief.md's "How it is
agreed" says: answers go in, you say what changed, and you ask again. A
brief the owner already agreed for this change is taken as given.

## 4. Write the spec

Write it in spec.md's shape, starting from the agreed brief, and cut
the pieces by pieces.md. It is for a reader who knows the product and will
decide in one read whether to go ahead.

## 5. Get approval

Put the whole spec where the owner reads it, ask for approval, and stop.

- **In a conversation:** save the spec in a directory outside the
  repository (the session's scratchpad or a temporary directory) and give
  its full path. In the reply, give the summary, the pieces in a
  line each and the marked decisions. Ask the decisions and the go-ahead in
  one AskUserQuestion, with the option the spec assumes first.
- **Where the work is a task in a tracker:** ask on
  the task, with the whole spec in the question, so the answer and the spec
  stay with the work. The task then waits for the owner.

Put the answers into the spec. If they change the design or the order, show
the changed part again before building.

## 6. Record the pieces

Once approved, the brief, the spec and the pieces go where spec.md's
"Where it lives" says, because the next piece is usually built by a session
that has seen none of this: the track's doc and its brief in
`docs/dev/work/` (or wherever the repository keeps its work docs, here and
below), going in with the first piece's pull request; comments on the task
and a step per piece, where the work is a task in a tracker; or the files
outside the repository. For the last, say that a later session finds them
only by their paths, and that they won't outlive the machine's clean-up.
Ideas are listed for the owner as notes to add.

Nothing committed names a tracker item, and no code comment says "piece 2 of
5": the repository has to read without the plan.

## 7. Between pieces

Every session after the approval starts here.

1. **Read where things stand:** the spec, which pieces are accepted, which
   are merged, which one is in review, and what the reviews said. Look for
   the spec and its brief where step 6 put them: the comment on the task; `docs/dev/work/` on
   the default branch, then on the open piece's branch; otherwise the path
   the owner gives. Never rewrite the spec from memory. If the spec is
   approved but not recorded yet, do [step 6](#6-record-the-pieces) first.
2. **A piece in review comes first.** If changes were asked, make them on
   that piece's branch and ask for review again. Don't start the next piece
   while one waits for review or has changes asked, unless the owner said
   to.
3. **Mark the accepted piece as done** where the pieces are recorded: in a
   tracker, tick it. In the repository's own files its pull request already
   did; commit nothing to the default branch for it.
4. **Keep a stacked piece current.** If a piece was built on the branch of
   one that has merged since, merge the default branch into it and point
   its pull request at the default branch.
5. **Read the rest of the spec against what is now known.** A piece often
   teaches something: a part turned out simpler, a later piece isn't needed,
   the order should change.
   - A change inside a piece that hasn't started (its detail, its size) you
     just make, and say so in a line.
   - A change to the brief, to the design, to what a piece delivers, or to the
     number or order of pieces is the owner's: show what changes and why, ask, and
     stop until they answer. If this comes up while a piece is half built,
     push its branch as a draft pull request and say where it is before
     asking.
6. **Take the next piece** whose needs are all accepted.

## 8. Build a piece

Build it with `/implement`: one loop, with the piece's own instructions for
the implementer, its reviews and its pull request. Give it the piece and the approved spec, and say what
is given:

- The brief and the spec's Design and Decisions are settled. The piece's
  entry in the spec, with that brief above it, is the piece's own brief:
  `/implement` asks for no other brief and writes no other spec, doesn't
  reopen them and doesn't ask the owner about them again.
- The piece's scope is its lines in the spec. What belongs to a later piece
  is out, even where it would be easy to add now.
- "Done when" is what done means.
- The piece's "Shipped alone" line is a requirement. What it needs (a case
  refused until a later piece, a part left unwired, an old shape still
  read) is asked for, not a limit to cut, and the pull request names it
  with the piece that removes it.

Start from the latest default branch. If the piece before is accepted but
not merged yet, branch from its branch, open the pull request against it,
and say so in the description. Run the checks yourself there if the
project's CI only runs on pull requests to the default branch.

The pull request's description says, in its own words, what this piece adds,
what already exists and what comes after it, so a reviewer can judge it
without the spec.

Then ask for review of the piece and stop. Report: the pull request, what
the piece did, anything that changed against the spec, and which piece is
next.

## 9. The last piece

When the last piece is accepted:

- Check the whole against the brief and each "Done when". Something
  missing is one more piece, not a note.
- Update the docs the project keeps current, where the pieces left them
  behind. A track's doc in `docs/dev/work/` dissolves with its brief in the last
  piece's pull request, as the project's rules say.
- Hand over the Ideas, so each entry becomes a task or a note or is
  dropped.
- Say that the work is complete, with the pull requests in order.
