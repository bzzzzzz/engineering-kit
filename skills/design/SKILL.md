---
name: design
description: >-
  Use when the user runs /design, or asks to design, work out or plan a
  product, a feature area or a new surface before
  building it: "let's design
  X", "work out the product", "what should the first version be", "continue
  the design". Applies the method from the engineering
  knowledge base (engineering/design/product.md), one level at a time,
  stopping for the owner's review after each step. It starts with a brief,
  a file of its own that says what, why, in what scope and roughly how
  (engineering/documents/brief.md), and nothing of the design is drafted
  until the owner agrees to its text; an agreed brief that exists is taken
  as given. Then the golden path, workflows, system
  behaviours, interface by frequency and necessity, and a closing list of
  what the system must hold.
  A small design, one that can be said short without losing what
  matters, takes a short path after the brief: the remaining four steps in one
  draft, reviewed once. What the system is made of is not designed here:
  that is /design-architecture, after this. Nor is the order of the work:
  that is /plan-work.
  Writes the design into the repository as a draft pull request. Never
  writes product code.
argument-hint: "<what to design> | continue"
user-invocable: true
---

# Design

$ARGUMENTS

The method lives in the base: `${CLAUDE_PLUGIN_ROOT}/engineering/design/product.md` holds the five steps, what each
one produces, the rules for staying at a step's level and the review rules. What the documents are is in
`${CLAUDE_PLUGIN_ROOT}/engineering/documents/`: its README has the rules for the text, `brief.md` the brief, and
`design.md` the design's shape, how it scales, where it lives and what makes it ready for its readers. This skill is
the procedure. Read product.md and those three in full before anything else, every time; don't work from memory of
them. Read `${CLAUDE_PLUGIN_ROOT}/engineering/discretion.md` too: what you decide on your own, what you call out, what
you ask first, and how to ask; and `${CLAUDE_PLUGIN_ROOT}/engineering/effort.md` for how a size is judged. Keep the
user posted with one short line at each move: scale chosen, brief drafted, brief agreed, step N drafted, review found
X, stopped for your review.

## Rules

- **One step per turn, and the owner says when to go on.** Draft the step, stop, and wait for the owner. Never
  start the next step in the same turn, and never draft ahead "to save time". Answering a step's calls is not a
  go-ahead: apply the answers, commit, say what changed, and stop again, so the owner can read the result. Start
  the next step only when the owner says to go on ("next", "continue", "go on"). The one exception is a short
  design, chosen at Start by design.md's conditions and said out loud: after its brief is agreed, its four
  remaining sections are one draft and one review.
- **The brief comes first, in its own file.** Step 1 is the brief, `<name>-brief.md`, in brief.md's shape. It is
  drafted and agreed on its own, and the design file isn't created until the owner says yes to the brief's text,
  because the why, the scope and the approach steer every step after it, and they are cheapest to change here. An
  agreed brief that already exists (one `/design-brief` wrote) is taken as given.
- **Stay at the level.** product.md's "Staying at the level" binds everything you write and say, in the doc and in
  the conversation. A thought from a lower level that doesn't change this step goes to Parked in one line, without
  discussion. Nothing is a constraint unless the brief states it.
- **Agreed steps are given.** Change one only when the owner says so, or after showing a contradiction and
  asking.
- **The owner's words are the scope.** What they asked to design is what gets designed. A neighbouring idea is an
  Ideas line, not a section.
- **Risks are the owner's to accept.** The brief lists the dangers the approach takes on purpose, as brief.md
  says. One you see goes to the owner as a call, with your reading of why it's worth taking; it's written in only
  once they accept it.
- **The permanent docs get the core only.** docs.md's bars for product.md and decisions.md decide what leaves the
  design doc. Most commitments and nearly every choice stay in it.
- **No product code.** A spike is throwaway, lives outside the repository's source (the scratchpad
  directory), and only its answer goes into the doc.
- **Never write to the default branch.** The design goes on its own branch and arrives as a draft pull request.
  With the owner in the session and a clean enough working copy, the branch is checked out in the current working
  copy, so the owner reviews the doc where they already are; otherwise it goes in a worktree (Start, point 6).
- **The state lives in the docs,** so a fresh session can continue: a brief with no design beside it is still being
  agreed, and the design's header says which steps are agreed.
- **The doc reads without this skill.** A reader of the repository has never heard of this skill, its plugin, the
  base or its method, and can't open any of them. Nothing written into the repository or the pull request names
  them, cites one of their rules or sections, or uses a word that only they define. A rule that shaped the design
  is written out as the reason, in the doc's own words. The repository's own docs are fine to cite: any reader can
  open them. Finish checks this before the pull request.
- **Paths are the base's defaults.** `docs/dev/` and `docs/README.md` mean wherever the repository keeps its
  developer docs and its index: its CLAUDE.md names them, and a repository on the earlier layout has `design/`.
- **Plans and status go where the repository tracks them:** in `docs/dev/work/`, or in a tracker outside the
  repository when rule 2 of its CLAUDE.md says so (docs.md, "Work tracked outside the repository"). A repository
  with no docs layout yet tracks in its own files.
- **With an outside tracker, the design itself is never an item.** It is interactive work with the owner, and the
  doc's header holds its state. Don't add an item or a comment for it at Start or during the loop. If the design
  was started from an existing item, leave that item as it is until Finish.
- **New items only after asking.** Ideas may become items only at Finish, and only the
  ones the owner confirms after being asked in AskUserQuestion, one line each. Agreeing to the design, or
  answering a step's calls, is not that yes. A session nobody is talking to adds none: it lists them in the pull
  request's description for the owner to add.
- **The doc reads without the tracker.** Not every reader can open it. Nothing written into the repository names
  an item by key, title or link, or says that something is tracked there, at any step: not beside an Out line,
  an Ideas line or an assumption. When an existing item covers something the design leaves
  out, say what is left out in words and nothing more. The item points at the doc, never the doc at the item;
  keys go in the tracker's comments, the hand-off and the pull request's description.

## 1. Start

1. Read `${CLAUDE_PLUGIN_ROOT}/engineering/design/product.md`, and `docs.md` beside the base's README for where things go.
2. Read the repository, if there is one: `CLAUDE.md`, the README, `docs/README.md`, product.md, ux.md,
   architecture.md, decisions.md and `docs/dev/work/`, at the root and in the folder of any subproject the request
   touches. In an existing product these are the levels above and are given.
3. **Continue or start.** If the argument says `continue`, or a `work/` folder of the docs has a brief with no design
   beside it, or a design with an "Agreed so far" line and sections left, enter its worktree or branch, read both
   files, say which step is next, and go to section 2 of this skill if the brief isn't agreed yet, or to section 3
   if it is.
4. **Scale and place,** by design.md's "Scaling it" and "Where it lives", and docs.md's "More than one
   subproject". Three questions, answered before anything is written, and said in one line each:
   - **Which kind:** this skill writes a product design, for when what it does for its users is open. When that
     is settled and what the system is made of is the question, it is a technical design: say so, suggest
     `/design-architecture`, and stop.
   - **How much is being designed:** the whole of something (a product, or a subproject of one), a part of it (a
     feature area, a large work item, a new surface), or a part small enough for a short design. Say which steps are
     full, short or cited. A short design needs every condition of "Scaling it", point 5; when one is in doubt, take
     the full path and say which. If what it should do is already settled, and the shape of the change fits in one
     read, there is nothing to design: say so, suggest `/implement` for one pull request or `/build-in-pieces` for
     several, and stop. If the owner has already set what it's for and the scope and wants the whole doc at once, and
     it fits "Scaling it", point 6, suggest `/design-one-shot` instead, and stop.
   - **At which level it lives:** the product as a whole, or one subproject. A subsystem is a subproject when it
     has readers of its own and the repository gives it, or should give it, its own docs folders; a component of
     one product is not, and lives at the product's level. Work that crosses subprojects lives at the root.

   Together they give where the design is written and where its results go:

   | What is designed                           | The doc while in progress        | What is permanent, at Finish                                                                              |
   | ------------------------------------------ | -------------------------------- | --------------------------------------------------------------------------------------------------------- |
   | The product as a whole                     | `docs/dev/work/<name>.md`        | The root docs: product.md, ux.md, and the concepts and rules in architecture.md.                          |
   | A subproject, in full                      | `docs/<sub>/dev/work/<name>.md`  | The subproject's own `docs/<sub>/dev/` docs, created as needed. What all subprojects share goes to root.  |
   | A subsystem that is a component, in full   | `docs/dev/work/<name>.md`        | Its area in product.md, its rules as sections of architecture.md, its interfaces' jobs in ux.md. No new docs. |
   | A feature area, work item or surface       | the `work/` of its level         | Only the core commitments, into that level's product.md. The rest stays in the track's doc until built.   |
   | The same, as a short design                | the `work/` of its level         | The same. Often no commitment is core, and nothing leaves the track's doc.                                |

   The docs of the levels above are given: for a subproject, the root docs; for a part, the docs of its level and
   the root. If the level or the scale can't be told from the request and the repository, ask in step 5's
   question, with your reading first.
5. **Collect and ask.** Save the owner's goals and scope as said, in a scratch file outside the repository; find what
   exists today as facts, from the repository and the docs this design builds on, delegating independent threads to
   explore subagents and checking yourself the facts the brief rests on. Say what you found in a few lines. Then,
   when the request and the repository leave anything open that the brief needs, ask once, in one AskUserQuestion
   with your recommendation first, together with anything open about scale or placement: what is fixed before the
   design starts (who it's for, the stack, a deadline, what must not change)? What exists today that this replaces
   or must live beside, and who uses it? What does it wait on from other teams? The goals, the scope's edges, the
   measures with their numbers, the extra sections the brief needs, and the accepted risks for the owner to accept
   or reject. A cause, goal or number no source gives is asked for, not written. Skip the question only when the
   context already answers all of it, and say so. What the owner states and what the repository shows (the stack in
   use, the product's existing commitments, its current docs, any system a doc above names as replaced or retired)
   are all the constraints there are. The brief tells them as facts.
6. **Branch.** `git fetch origin`, then pick where the branch `design-<name>` lives, and say which in one line:
   - **The current working copy,** when the owner is in the session and the working copy is clean enough: nothing
     staged, no uncommitted change to a file the design will write (the doc, the index, the tracker), and the
     current branch is the default one or has nothing that isn't on `origin/<default>`. Untracked files and
     unrelated edits are fine and stay untouched. `git switch -c design-<name> origin/<default>`; if git refuses,
     use a worktree.
   - **A worktree** otherwise, or when the owner asks for one: leave an earlier worktree with ExitWorktree
     (`keep`); EnterWorktree (load it with ToolSearch if needed) named `design-<name>`.

   Every commit stages only the design's own files by path, never `git add -A`, so unrelated edits in the working
   copy stay out. With no repository yet, write in the directory the user names and skip the pull request;
   `/docs-layout` sets the docs up later.
7. Create `<name>-brief.md` in the `work/` folder step 4 chose, with a row in `docs/README.md`. In a repository that
   tracks in its own files, record the track with a line under Tracks in its tracker, `docs/dev/work/README.md`,
   when it has one ("<Name>: <what it is>. Brief being agreed."). A repository that tracks its work elsewhere gets
   nothing for the track: no item.

## 2. The brief

Step 1. An agreed brief that already exists is read, said to be given, and not reopened: go to point 6.

1. **Draft** the brief in brief.md's shape, as prose, under the rules for the text. It carries everything
   product.md's step 1 asks of a design's brief: what it gives in the user's words, what it isn't, the shape of the
   offering, and the measures with today's number or when the baseline is taken. For a feature area or a new
   surface it states its value against the product's pitch and links to what the levels above already say.
2. **Check your own draft** against "Staying at the level": nothing from the golden path down (no commitments,
   behaviours or components; a thought of that kind waits for the design's Parked list), and nothing missing:
   the measures and the accepted risks are the ones most often dropped. Then do "The read before it's done" as
   someone who wasn't in the conversation.
3. **Review** only when the owner asks: `/consilium` on the brief, as `/design-brief` says.
4. **Commit** the brief on the branch, staging it by path ("Design: brief").
5. **Hand off and iterate,** as brief.md's "How it is agreed" says: the brief's path, the calls you made and the ones
   that are the owner's, numbered with your recommendation first, the assumptions you are least sure of, and any
   source still missing. Each remark is carried through the whole brief, committed, and said back. Answers are not
   the yes: ask for it again once they are in. Take as many rounds as it needs.
6. **When the owner says yes to the text,** create the design, `<name>.md`, beside the brief, with this skeleton and
   a row in `docs/README.md`; set the tracker's line to "In design"; commit, and start the golden path. Its header's
   first line names the level when it is a subproject.

```markdown
# <Name>: design

<What is designed, in a sentence or two.> It starts from [the brief](<name>-brief.md). Design in progress. Agreed so
far: the brief.

## Concepts

## Assumptions and dependencies

## Golden path
## Workflows
## Behaviours
## Interface
## What the system must hold

## Parked

Thoughts from a lower level than the step that met them. One line each, not discussed until their step.

## Ideas

Outside the scope. Not commitments.
```

Later steps keep the brief true. A concept the design names goes into the design's Concepts, its states and moves
staying in Behaviours; an assumption or dependency a step meets goes into the design's list, with how and when it is
checked or what waits for it. Anything that would change an answer in the brief, such as the scope, a measure,
a risk or the approach, is raised as a call first, and the brief is changed only with the owner's yes.

## 3. The loop

Each step from the golden path on is one pass of this loop.

1. **Draft the step** in its section, in the shape product.md gives for it, at its level. For step 5, read the
   base file for the kind of surface first (`design/ux.md`, `cli.md` or `api.md`), or the repository's slice of it.
2. **Check your own draft** against "Staying at the level": delete or park every statement that answers a lower
   step's question or says what the system is made of, every use case built on an actor or pressure nobody
   stated, every addition that fails the three tests of rule 7, and every limit on what an actor may do that nothing above asks for. Such a limit
   becomes a line under Open for now (product.md, step 4), not a rule. Then check the step is whole: every part
   product.md gives for the step is there, or says "none, because" in a line. Expectations and the measures of how
   we'll know it worked are the ones most often dropped. Check it against the docs of the levels above too,
   including any doc that defines the contracts between subsystems: a statement that disagrees with one is fixed here or raised as a call.
3. **Review,** when the scale is a product and the step is 4 or 5, or when the user asks for one: the subagent
   below. Judge each finding yourself; fix what holds, and keep the rest for the hand-off as declined, with the
   reason.
4. **Commit** the doc on the branch, staging it by path, with a one-line message ("Design: step 3, workflows").
5. **Hand off.** In the reply: the step's content in full or its path if long, what you assumed, the limits you
   left open and any you kept with the reason for each, the reviewer's findings you declined, and the calls that are the
   owner's, asked in one AskUserQuestion with your recommendation first. Ask only what this step's level decides.
6. **When the owner answers,** apply the changes, commit, and stop for their review. The reply names the doc's
   path and says in a few lines what the answers changed, then ends with one line asking the owner to read the
   step and say "next" when it's right or what to change. Don't draft anything of the next step. If an answer
   changes an earlier step, change that step first and say what else it moved.
7. **Wait for the go-ahead.** When the owner asks for changes, make them, commit and stop again. When they say to
   go on, set "Agreed so far: the brief, and the golden path to <section>" in the header, commit, and start the next
   step.

### The short design

One pass of the same loop over the four sections after the brief, when Start chose it. The brief comes first and is
agreed on its own, as for any design, kept short: a few paragraphs against the product's pitch.

1. **Draft the sections in order,** each at its level and taking the brief and the ones above it as given, each as
   long as it has something to say: the path, only the flows that
   change and the expectations the change moves or adds, the rules with three to five scenarios walked by hand,
   only the screens or commands touched, each with its wireframe or command lines, and the closing section in a
   line naming the components it touches. As short as it can be without dropping a detail
   that matters. A section with nothing new says so in a line and
   cites the doc above.
2. **Check your own draft** as in the loop, section by section. The level rules bind inside one draft as they do
   across turns: a rule doesn't appear in the path, a schema doesn't appear in a rule.
3. **If it outgrows the conditions** while you write (it can no longer be read and decided in one go, or keeping
   it short means leaving out a rule, a state or a flow; a new actor; a choice costly to reverse; a call whose
   answer changes another section), stop at the section where it did. Keep the sections above it,
   hand those off for review, and go on step by step. Say that the path changed and why.
4. **No reviewer** unless the user asks for one. Then it gets the whole doc and the levels of all five steps.
5. **Commit and hand off:** the whole doc in the reply, what you assumed, the limits left open, and every
   owner's call in one AskUserQuestion, your recommendation first, ordered from the golden path down so an answer
   high up is read before the ones it could change.
6. **When the owner answers,** apply the changes from the top section down, commit, say what changed, and stop for
   their review as in the loop. When they say to go on, set the header to agreed, commit, and go to Finish. A short
   design finishes as a feature does.

## 4. The reviewer

A fresh general-purpose subagent with `model: "opus"`, read-only. It gets the step's section, the agreed sections
above it, the brief, the docs of the levels above with any doc that defines contracts between subsystems, and the
rules, with discretion.md among them. It does not get the conversation, your reasons, the Parked list or the code.

```
Review step <N> (<name>) of the design in <path>, section "<heading>". Read only.

## What is given
The brief (<the brief's path>) and the sections before "<heading>" are agreed. <For a
subproject, a feature or a surface: and <the product.md, ux.md and architecture.md of the levels above, and the doc that
defines the contracts between subsystems, if any> as they stand.> Take them as given, and report a statement here that
contradicts one of them. Nothing else constrains this design.

## The level
This step decides: <the row's "Decides">. It does not decide: <the row's "Not here">.

<"Staying at the level" from product.md, verbatim, with "Reviewing a step">

## How to review
Read ${CLAUDE_PLUGIN_ROOT}/engineering/review.md and follow its Rules, "What to look at" for a design ("The design
of the solution", then "A design"), and its
Rating, within this step's level. The kinds of finding and the caps are the ones above.
Read ${CLAUDE_PLUGIN_ROOT}/engineering/discretion.md, "Facts" and "Assumptions": a statement here that rests on
something nobody found, such as a user, a system, a scale or a process, is a finding of the kind "unneeded".

## Report
At most seven findings, highest priority first, each with: the priority, the statement quoted, the kind
(contradiction, gap, ambiguity, unneeded), what is wrong in one or two sentences, and the smallest change to this
section that fixes it. Then at most three parked lines. If you find nothing, say so; don't pad the list.
```

Drop a finding that fails the test (its fix belongs to a lower level) even if it is true; if it's worth
remembering, it becomes a Parked line.

## 5. Finish

After the owner agrees step 5, Interface, or a short design as a whole:

**First, write the closing section,** What the system must hold, as product.md says: the commitments, the
expectations, the rules, the surfaces, the people and systems it touches, and what it leans on that nobody has seen
work, each of those checked with a spike or against the neighbour's documentation. It decides nothing new. Say
whether a technical design comes next, or name the components this design touches and say that none is added.
Commit it and show it to the owner; a commitment that a check broke goes to them as a call. Then:


1. **Place what is permanent,** in the docs Start's table named, by design.md's "Where it lives" and docs.md's
   shapes and bars. Apply the bars yourself, and when in doubt leave it in the track's doc.
   - **A product:** the pitch, the core commitments and the core expectations into product.md; the users, the job of
     each interface, the core flows and what holds across interfaces into ux.md, never the wireframes or a screen's
     states; the concepts and rules into architecture.md; and into decisions.md only the choices
     that pass its three tests. A repository with no docs layout yet gets it from docs.md's "Setting up a new
     repository" in the same change.
   - **A subproject:** the same four, in `docs/<sub>/dev/`, each created only if the subproject has something of
     its own to put there. A commitment, rule or mechanism that holds for every subproject goes into the root doc
     and the subproject's doc links up to it. Add the subproject's docs to the index, and one line to the root
     product.md saying what the subproject is for, if it has none.
   - **A subsystem that is a component:** an area in product.md within its budget, a section of architecture.md
     per mechanism, what passes ux.md's bar in ux.md, and a decisions.md entry only for a choice that passes the
     tests. No doc of its own outside `work/`.
   - **A feature area, a work item or a surface:** the core commitments and expectations into the product.md of
     its level, within the area's budget, and nothing else. The rest stays in the track's doc until it's built.

   A design writes no user's or operator's page: those describe what ships and come with the change that builds
   it. Where the design creates the need for one, name the page in the pull request's description.
2. **In a repository that tracks its work outside the repository,** this replaces the split below. The design stays
   one file, `work/<name>.md`, beside its brief: its header line has no status, each core commitment keeps its number
   and a one-line title beside a pointer to product.md, and the Ideas section is removed once its lines are in the
   tracker. What goes to the tracker, following docs.md's "Work tracked outside the repository": an item
   for each Idea. The work items come later, with the work plan. Ask before adding any: list them in one AskUserQuestion, one line each, after the pull
   request is up, and add only the ones the owner confirms. A session nobody is talking to adds none and lists them in
   the pull request's description. If the design was started from an existing item, comment on it that the design is
   agreed. If the tracker can't be reached in this session, leave the Ideas section out all
   the same and list every item in the pull request's description and the report, ready for the owner to add. Then go
   to step 4 of this list.
3. **Otherwise split the doc in two,** in docs.md's shapes. Rename the design doc to `work/<track>-design.md` with
   `git mv`: the design's sections as they are, each core commitment kept as its number and a one-line title beside a
   pointer to product.md,
   then Parked and Ideas; its header links to the track's doc and has no status. Then write
   `work/<track>.md` as the track's doc: a few lines on what it is and why, and one line linking to the
   design. It has no plan yet: the work plan is written into it once this design is merged. Give the design doc
   its own row in the index, and set the track's line in the tracker to "Designed". A design under about three
   hundred lines stays in the track's doc, as its Design section. The brief
   stays as it is, with its row in the index, and the track's first paragraph links to it.
4. **Make it ready for its readers,** by design.md's "Ready for its readers" and the rules for the text: the brief
   still agrees with what the later steps decided, each Open for now line is restated as the default taken now with
   what would reopen it, no team is named as doing or owning the work, and the rest reads on its own. A contradiction
   or a gap this turns up goes to the owner; it isn't fixed in passing.
5. **Read it as a stranger.** Go through `git diff origin/<default>...HEAD` in full, every file the branch adds or
   changes, as someone who knows only this repository. Remove or rewrite:
   - a mention of this skill or another one (`/design`, `/implement`), of the plugin they come from, "the base", "the
     knowledge base" or "the method", and any path outside the repository;
   - a citation of a rule or section the reader can't open ("by rule 6", "Staying at the level", "the three
     tests"): say what the rule says, or drop the sentence if the design stands without it;
   - the process's own bookkeeping: "step N" where it means a step of the method and not a section of this doc,
     the "Agreed so far" line and any other status line, reviewer findings, and what was asked
     and answered in the session;
   - a word the doc uses but never explains. A section that keeps its name, such as Parked, keeps the line under
     its heading that says what it holds.

   `git diff origin/<default>...HEAD | grep -inE 'plugins/|~/|skill|knowledge base|the base|the method|/design|/implement'`
   catches the literal ones; the read catches the rest. The pull request's description passes the same read.
   Commit the result, so the branch's last commit is clean.
6. **Check:** the link check from docs.md, and the project's Markdown formatters.
7. **Pull request:** `git fetch origin`, `git merge origin/<default>`, push, `gh pr create --draft`. The description:
   what was designed, the value in two lines and how we'll know it worked, the golden path,
   the choices made with their alternatives, the expectations with their numbers, what is out, and every point added
   to product.md or decisions.md,
   named, so the owner can strike one. Follow the session's attribution rules, and `write-like-human` if available.
8. **Report:** the PR link, the branch and where it is checked out (the current working copy or the worktree's
   path), and what comes next, in a line with the reason. Don't start it.
   - **The system is new or changes shape:** `/design-architecture`, for the technical design, and `/plan-work`
     after that.
   - **It adds no component and no contract, and one person or session can build it:** `/implement` for one pull
     request, `/build-in-pieces` for several, with the design as given.
   - **It adds none, and building it is more than that:** `/plan-work`, on the architecture that exists.
