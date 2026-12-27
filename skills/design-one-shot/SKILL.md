---
name: design-one-shot
description: >-
  Use when the user runs /design-one-shot, or asks for a design of a small,
  well-bounded project drafted in one go: "write a design for this, one
  shot", "draft the whole design doc and I'll review it", "design doc for
  the first slice of X". The owner gives the goals and the scope up front;
  this researches what exists today, writes the brief with the few calls
  that change the shape and gets the owner's yes to it, then drafts the rest
  of the design in one pass (engineering/documents/design.md) and iterates
  on the owner's remarks one commit at a time. Drafts a product design or a
  technical design this way; for a technical one it first finds how things
  are built and run here, and shows that before choosing anything. Not for a product or a
  subproject in full, or anything whose value is still open: that is
  /design, step by step. An agreed brief from /design-brief is taken as
  given.
argument-hint: "<what to design, and the goals>"
user-invocable: true
---

# Design, one shot

$ARGUMENTS

Some designs are small enough to draft whole: a project with one team behind it, a handful of calls that shape it and
can all be made up front, an owner in the session who knows what they want and why. Going step by step costs them a review per level for
answers they already have. This skill agrees the brief, drafts the rest at once, and lets the owner shape it by
remarks.

Read `${CLAUDE_PLUGIN_ROOT}/engineering/design/product.md` and every file of
`${CLAUDE_PLUGIN_ROOT}/engineering/documents/` that applies (its README, `brief.md`, `design.md`) in full before
anything else, every time. product.md holds the steps and their levels, which still bind every section; the documents
hold what the brief and the design are, their shapes and the rules for their text. For a technical design, the
method is `${CLAUDE_PLUGIN_ROOT}/engineering/design/architecture.md` and the document is `technical-design.md`: read
those too. Read
`${CLAUDE_PLUGIN_ROOT}/engineering/discretion.md` too: what you decide on your own, what you call out, what you ask
first, and how to ask; and `${CLAUDE_PLUGIN_ROOT}/engineering/effort.md` for how a size is judged. Keep the user
posted with one short line at each move.

## Rules

- **The owner's words are the goals and the scope.** Write them down as said, in the session's files or a scratch
  file outside the repository, before anything else. A cause, a number or a goal that the owner didn't state and no
  source shows is asked for, not written.
- **The brief is agreed before the design is drafted.** One pass means one pass over the steps after it, never
  over the brief too.
- **Calls go to the owner, in the conversation.** Ask in plain text, numbered, each with your recommendation first.
  Never put a question in a tracker or the doc. When a form is used, the whole question goes in the form's message:
  text written before it may not be shown.
- **Findings go to the owner before they go in the doc.** A reviewer's finding, or one of your own about a section
  the owner has shaped, is brought up first and applied only once the owner says so.
- **One remark, one commit.** Apply each remark of the owner's, commit the doc by path, and say in a few lines what
  changed. Never push, open a pull request or create tracker items until the owner asks.
- **Stay at each section's level,** as product.md's "Staying at the level" says, within the one draft.
- **No product code.** A spike is throwaway and lives outside the repository.

## 1. Is it this size

Say first which kind it is: a product design, when what it does for its users is what the owner wants written
down, or a technical design, when that is settled and what the system is made of is the subject. A request for
both is two documents, the product design first.

It fits when it is a scoped project, as design.md's "Scaling it", point 6, says (technical-design.md's, point 3,
for a technical design): the owner has said what it's for and
what's in and out, it is a project or a slice of a larger design whose docs are written down, every call that shapes
it can be asked in the brief, about six or fewer, and nothing it leans on is unproven. Otherwise say which skill fits,
and stop: `/design` for a product, a subproject in full or anything whose value is open; `/build-in-pieces` or
`/implement` when only how to build it is open. If, while collecting or drafting, what it's for turns out to be open,
a mechanism turns out to need a spike, or a call turns up whose answer would change a section already written, stop,
say so, and suggest `/design`.

## 2. Collect

1. Save the owner's goals and scope, as said: the long-term goal, and the short-term one when they give it, since it
   often decides what's in scope. Ask for the short-term goal when the scope can't be cut without it, and for the
   wider goals, programmes or priority docs the work serves, with their links, when the owner hasn't named them.
2. Read the repository's instructions, its docs index and any design the request slices or builds on.
3. Find out what exists today, as facts: the code, the workflows or services it replaces, who and what uses them, how
   often, and what they send or call. Look, don't guess: read the files, list the runs, read the shared definitions.
   Delegate independent threads to explore subagents; check the facts the shape depends on yourself.
4. When the design replaces something, list what that thing does without anyone calling it out: every trigger,
   branch and mode it handles, every tool or resource it provisions, and every system that reads or requires its
   outputs, such as required checks, compliance or health systems, events, tags and comments. These are found, not
   imagined. Mark each as kept, changed or retired, and what happens to it in the meantime.
5. Note what the design will need from outside the repository and whether it exists yet.
6. **For a technical design, collect its Ground,** as architecture.md's step 2 and `/design-architecture`'s section
   3 say: for each need, what this codebase and this organization already use, with the source; what the world
   offers where nothing here fits, researched now and dated; and the owner's preferences, asked once. Show it to
   the owner with the brief, or before the draft when there is no brief to write. No technology is named in the
   draft that this didn't look up, and one off the usual way here is a call for the owner, among the brief's.

## 3. The brief

An agreed brief that already exists is taken as given: read it, say so, and go to step 4.

1. **Branch.** `git fetch origin`, then `git switch -c design-<name> origin/<default>` in the current working copy
   when it has no staged change and nothing uncommitted in the files the design writes; a worktree otherwise, or when
   the owner asks. Commits stage the design's files by path.
2. **Write the brief,** `<name>-brief.md` in the `work/` folder of the level the design belongs to, with a row in
   that level's index, in brief.md's shape. Make the calls the request leaves open, and read it as someone who wasn't
   in the conversation.
3. **Commit** ("Design: brief") and hand off: the path, what you found in a few lines, and the calls whose answers
   change the design's shape, about three to six, numbered, each with your recommendation first: a departure from a
   larger design, what stays the same for users, what is in and what waits, where something lives. The accepted risks
   are always among them: the dangers the approach takes on purpose, each with your reading of why it's worth taking,
   for the owner to accept or reject.
4. **Iterate until the owner says yes to the text,** as brief.md's "How it is agreed" says: apply each answer, commit,
   say what changed, and ask again. Draft nothing of the design before that yes.

## 4. Draft

1. **Write the rest of the design,** `<name>.md` beside the brief, in design.md's shape, every section at its level,
   with the brief as given. A technical design is `<name>-architecture.md`, in technical-design.md's shape, with
   every technology's source beside it and the migration from what runs today. Make the calls the owner didn't, and list them.
2. **Make it ready for its readers,** as design.md says, and do "The read before it's done". Check the links and
   the width.
3. **Commit** ("Design: <name>") and hand off: the path, the calls you made with a number each so the owner can
   answer by number, and whether they want a review or to read it first.

## 5. Iterate

Each remark of the owner's is one pass: apply it, commit, say what changed. When a remark is a question ("does it
connect to X?", "where should Y go?"), answer it with your recommendation and the text you'd write, and apply it only
when the owner says yes. When a remark changes a term, a number or a section's place, carry it through the whole doc:
references and the concepts. A remark that changes an answer in the brief changes
the brief first, and is said as such.

## 6. Review, when asked

Run `/consilium` on the brief and the design, with their level as a design, and give the reviewers, besides them and
the designs and docs they build on: the repository's rules for its docs, "Staying at the level" from product.md whole,
the rules for the text, and discretion.md. Ask for the four kinds of finding of product.md's "Reviewing a step", and a
fifth: a sentence that doesn't read on its own. Bring the merged list to the owner, numbered, with your view on each,
and apply only what the owner picks.

The owner asking for the review is the explicit call that skill needs: it can't be started as a tool, so read
`${CLAUDE_PLUGIN_ROOT}/skills/consilium/SKILL.md` and follow it.

## 7. Hand over, when asked

- **Before the pull request,** go through design.md's "Ready for its readers" once more: remarks move sections and
  terms, and the doc has to read on its own again.
- **Pull request:** merge the default branch, push, and open a draft pull request with the repository's template,
  every section filled. The description says what was designed, why and the main choices.
- **Tracking the work:** however the repository tracks its work, in its own files or outside, as `/design`'s Finish
  describes. Propose what you would add first, in plain text, one line per item, and add only what the owner
  confirms. Each item reads on its own and points at the design as it will be once merged; leave out who owns or does
  the work unless the owner names it.
- **What comes next:** say it in a line, as `/design`'s report does: `/implement` or `/build-in-pieces` when one
  person or session can build it, `/plan-work` for the work plan when it is more, with a technical design first when
  this was a product design whose system is new or changes shape. Don't start it.
