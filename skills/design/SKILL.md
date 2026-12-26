---
name: design
description: >-
  Use when the user runs /design, or asks to design, work out or plan a
  product, a feature area or a new surface before building it: "let's design
  X", "work out the product", "what should the first version be", "plan the
  stages", "continue the design". Applies the method from the engineering
  knowledge base (engineering/design/product.md), one level at a time,
  stopping for the owner's review after each step. It starts with a brief,
  as /design-brief writes one: the why, the what, the scope and the approach
  in the doc's final one-read shape, asking what the context leaves open,
  agreed with the owner before anything else; unless the owner says to skip
  it or an agreed brief exists. Then the golden path, workflows, system
  behaviours, interface by frequency and necessity, parts and contracts, then
  stages. A small design, one that can be said short without losing what
  matters, takes a short path after the brief: the remaining six steps in one
  draft, reviewed once.
  Writes the design into the repository as a draft pull request. Never
  writes product code.
argument-hint: "<what to design> | continue"
user-invocable: true
---

# Design

$ARGUMENTS

The method lives in the base: `${CLAUDE_PLUGIN_ROOT}/engineering/design/product.md` holds the seven steps, what each one
produces, the rules for staying at a step's level, the review rules, how it scales and where the results live.
This skill is the procedure. Read product.md in full before anything else, every time; don't work from memory of
it. Read `${CLAUDE_PLUGIN_ROOT}/engineering/design/write-up.md` and `${CLAUDE_PLUGIN_ROOT}/skills/design-brief/SKILL.md`
too: the design opens with a brief in write-up.md's shape, and step 1 is written the way `/design-brief` writes one.
Keep the user posted with one short line at each move: scale chosen, brief drafted, step N drafted, review found X,
stopped for your review.

## Rules

- **One step per turn, and the owner says when to go on.** Draft the step, stop, and wait for the owner. Never
  start the next step in the same turn, and never draft ahead "to save time". Answering a step's calls is not a
  go-ahead: apply the answers, commit, say what changed, and stop again, so the owner can read the result. Start
  the next step only when the owner says to go on ("next", "continue", "go on"). The one exception is a short
  design, chosen at Start by product.md's conditions and said out loud: after its brief is agreed, its six
  remaining sections are one draft and one review.
- **The brief comes first.** Step 1 is the brief: write-up.md's opening, sections 1 to 8, which holds everything
  product.md's Value asks for. It is drafted and agreed on its own before the golden path is started,
  because the why, the problem and the scope are what steer every step after it. Skip it only when the owner says
  so, or take an agreed brief that already exists (one `/design-brief` wrote) as given; see "Without a brief".
- **Stay at the level.** product.md's "Staying at the level" binds everything you write and say, in the doc and in
  the conversation. A thought from a lower level that doesn't change this step goes to Parked in one line, without
  discussion. Nothing is a constraint unless the brief states it, in its Background or How it's built.
- **Agreed steps are given.** Change one only when the owner says so, or after showing a contradiction and
  asking.
- **The owner's words are the scope.** What they asked to design is what gets designed. A neighbouring idea is an
  Ideas line, not a section.
- **Risks are the owner's to accept.** The brief's goal and scope list the dangers the approach takes on purpose,
  as product.md's Value says.
  One you see goes to the owner as a call, with your reading of why it's worth taking; it's written in only once
  they accept it.
- **The permanent docs get the core only.** docs.md's bars for product.md and decisions.md decide what leaves the
  design doc. Most commitments and nearly every choice stay in it.
- **No product code.** A spike for step 6 is throwaway, lives outside the repository's source (the scratchpad
  directory), and only its answer goes into the doc.
- **Never write to the default branch.** The design goes on its own branch and arrives as a draft pull request.
  With the owner in the session and a clean enough working copy, the branch is checked out in the current working
  copy, so the owner reviews the doc where they already are; otherwise it goes in a worktree (Start, point 6).
- **The state lives in the doc,** so a fresh session can continue: its header says which sections are agreed.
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
- **New items only after asking.** Stage pieces, stage 2 and Ideas may become items only at Finish, and only the
  ones the owner confirms after being asked in AskUserQuestion, one line each. Agreeing to the design, or
  answering a step's calls, is not that yes. A session nobody is talking to adds none: it lists them in the pull
  request's description for the owner to add.
- **The doc reads without the tracker.** Not every reader can open it. Nothing written into the repository names
  an item by key, title or link, or says that something is tracked there, at any step: not beside a stage's
  piece, an Out line, an Ideas line or an assumption. When an existing item covers something the design leaves
  out, say what is left out in words and nothing more. The item points at the doc, never the doc at the item;
  keys go in the tracker's comments, the hand-off and the pull request's description.

## 1. Start

1. Read `${CLAUDE_PLUGIN_ROOT}/engineering/design/product.md`, and `docs.md` beside the base's README for where things go.
2. Read the repository, if there is one: `CLAUDE.md`, the README, `docs/README.md`, product.md, ux.md,
   architecture.md, decisions.md and `docs/dev/work/`, at the root and in the folder of any subproject the request
   touches. In an existing product these are the levels above and are given.
3. **Continue or start.** If the argument says `continue`, or a doc in any `work/` folder of the docs has an "Agreed
   so far" line and sections left, enter its worktree or branch, read it, say which step is next, and go to section 2
   of this skill if the brief isn't agreed yet, or to section 3 if it is.
4. **Scale and place,** by product.md's "Scaling it" and "Where it lives", and docs.md's "More than one
   subproject". Two questions, answered before anything is written, and said in one line each:
   - **How much is being designed:** the whole of something (a product, or a subproject of one), a part of it (a
     feature area, a large work item, a new surface), or a part small enough for a short design. Say which steps
     are full, short or cited. A short design needs every condition of "Scaling it", point 5; when one is in
     doubt, take the full path and say which. If what it should do is already settled and only the building is
     open, there is nothing to design: say so, suggest `/implement` for one pull request or `/build-in-pieces`
     for several, and stop. If the owner has already set what it's for and the scope and wants the whole doc at
     once, and it fits "Scaling it", point 6, suggest `/design-one-shot` instead, and stop.
   - **At which level it lives:** the product as a whole, or one subproject. A subsystem is a subproject when it
     has readers of its own and the repository gives it, or should give it, its own docs folders; a component of
     one product is not, and lives at the product's level. Work that crosses subprojects lives at the root.

   Together they give where the design is written and where its results go:

   | What is designed                           | The doc while in progress        | What is permanent, at Finish                                                                              |
   | ------------------------------------------ | -------------------------------- | --------------------------------------------------------------------------------------------------------- |
   | The product as a whole                     | `docs/dev/work/<name>.md`        | The root docs: product.md, ux.md, architecture.md, decisions.md.                                          |
   | A subproject, in full                      | `docs/<sub>/dev/work/<name>.md`  | The subproject's own `docs/<sub>/dev/` docs, created as needed. What all subprojects share goes to root.  |
   | A subsystem that is a component, in full   | `docs/dev/work/<name>.md`        | Its area in product.md, its mechanisms as sections of architecture.md, its interfaces' jobs in ux.md. No new docs. |
   | A feature area, work item or surface       | the `work/` of its level         | Only the core commitments, into that level's product.md. The rest stays in the track's doc until built.   |
   | The same, as a short design                | the `work/` of its level         | The same. Often no commitment is core, and nothing leaves the track's doc.                                |

   The docs of the levels above are given: for a subproject, the root docs; for a part, the docs of its level and
   the root. If the level or the scale can't be told from the request and the repository, ask in step 5's
   question, with your reading first.
5. **Collect and ask,** as `/design-brief`'s Collect and "Ask the shaping calls" do. Save the owner's goals and scope as
   said, in a scratch file outside the repository; find what exists today as facts, from the repository and the docs
   this design builds on. Say what you found in a few lines. Then, when the request and the repository leave anything
   open that the brief needs, ask once, in one AskUserQuestion with your recommendation first, together with anything
   open about scale or placement: what is fixed before the design starts (who it's for, the stack, a deadline, what must
   not change)? What exists today that this replaces or must live beside, and who uses it? What does it wait on from
   other teams? The goals, the scope's edges, the measures with their numbers, the extra sections the brief needs, and
   the accepted risks for the owner to accept or reject. A cause, goal or number no source gives is asked for, not
   written. Skip the question only when the context already answers all of it, and say so. The brief lives in the design
   doc, so where it lives is not asked. What the owner states and what the repository shows (the stack in use, the
   product's existing commitments, its current docs, any system a doc above names as replaced or retired) are all the
   constraints there are. The brief tells them as facts, in Background and How it's built.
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
7. Create `<name>.md` in the `work/` folder step 4 chose, with this skeleton, and a row in `docs/README.md`. Its
   header's first line names the level when it is a subproject. In a repository that tracks in its own files,
   record the track with a line under Tracks in its tracker, `docs/dev/work/README.md`, when it has one ("<Name>:
   <what it is>. In design."). A repository that tracks its work elsewhere gets nothing for the track: no item.

```markdown
# <Name>: design

<Intro, one paragraph: what is designed, its effect on the people around it, where it sits among the designs it
builds on, and which goal it serves.> Design in progress. Agreed so far: nothing.

## Background
## The problem
## The goal and the scope
## Why now
## What it gives
## How it's built
## Concepts

<Extra sections the brief needs agreed, if any.>

## Golden path
## Workflows
## Behaviours
## Interface
## Parts
## Stages

## Parked

Thoughts from a lower level than the step that met them. One line each, not discussed until their step.

## Ideas

Outside the scope. Not commitments.
```

### Without a brief

When the owner says to skip the brief, the doc opens as the steps give it, in place of the brief's sections: a
Constraints list (what the owner stated or the repository shows; nothing else constrains the design), a **Today**
line under it (what exists that this replaces or lives beside, who uses it, what is kept, replaced or retired), an
Assumptions and dependencies list that each step adds to, and a "1. Value" section. Steps 1 and 2 are then drafted
and reviewed together, and Finish writes the opening up for its readers. Everywhere else, read "the brief" as these
lists and Value.

## 2. The brief

Step 1, written as `/design-brief` writes one, with these differences: it is the opening of the design doc on the
design branch, it is committed there, and it is agreed before the golden path starts.

1. **Draft** write-up.md's sections 1 to 8 in the skeleton's places, in prose and in its order, under its rules for
   the text: it reads on its own; no team named as owning the work; every cause, goal and number has a source. The
   brief carries all of product.md's Value, where write-up.md's table puts it: who it's for and the problem in the
   intro, Background and The problem; what it gives, what it isn't and how we'll know it worked in What it gives;
   the shape of the offering and the accepted risks in The goal and the scope. A section with nothing to say is
   left out. Add an extra section after Concepts only for what must be agreed now, opening with why, as a fact
   about the thing. About one to three pages; for a feature area or a new surface, a few paragraphs against the
   product's pitch, citing what the levels above already say.
2. **Check your own draft** against "Staying at the level": nothing from the golden path down (no commitments,
   behaviours, parts or stages; those go to Parked), and every part of Value is there: the measures with today's
   number or when the baseline is taken, and the accepted risks, are the ones most often dropped. Then read it
   front to back as someone who wasn't in the conversation, as write-up.md says.
3. **Review** only when the owner asks: `/consilium` on the brief, as `/design-brief` says.
4. **Commit** the doc on the branch, staging it by path ("Design: brief").
5. **Hand off and iterate** as the loop's points 5 to 7 do: the brief's path, the calls you made and the ones that
   are the owner's, numbered with your recommendation first, and any source still missing. Each remark is carried
   through the whole brief. When the owner says to go on, set "Agreed so far: the brief", commit, and start the
   golden path.

Later steps keep the brief true. A concept the design names goes into Concepts, its states and moves staying in
Behaviours; an assumption or dependency a step meets goes into How it's built, with how and when it is checked or
which piece waits for it; a change to the scope, a measure or a risk is raised as a call before it is written.

## 3. The loop

Each step from the golden path on is one pass of this loop.

1. **Draft the step** in its section, in the shape product.md gives for it, at its level. For step 5, read the
   base file for the kind of surface first (`design/ux.md`, `cli.md` or `api.md`), or the repository's slice of it.
2. **Check your own draft** against "Staying at the level": delete or park every statement that answers a lower
   step's question, every use case built on an actor or pressure nobody stated, every addition that fails
   the three tests of rule 7, and every limit on what an actor may do that nothing above asks for. Such a limit
   becomes a line under Open for now (product.md, step 4), not a rule. Then check the step is whole: every part
   product.md gives for the step is there, or says "none, because" in a line. Expectations, the measures of how
   we'll know it worked, the unproven mechanisms, Trust, and the coverage table of the stages are the ones most
   often dropped. Check it against the docs of the levels above too, including any doc that defines the contracts
   between subsystems: a statement that disagrees with one is fixed here or raised as a call.
3. **Review,** when the scale is a product and the step is 4, 5 or 6, or when the user asks for one: the subagent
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

One pass of the same loop over the six sections after the brief, when Start chose it. The brief comes first and is
agreed on its own, as for any design, kept short: a few paragraphs against the product's pitch.

1. **Draft the sections in order,** each at its level and taking the brief and the ones above it as given, each as
   long as it has something to say: the path, only the flows that
   change and the expectations the change moves or adds, the rules with three to five scenarios walked by hand,
   only the screens or commands touched, each with its wireframe or command lines, Parts in a line naming the parts
   and contracts it touches, then the pieces with what done means. As short as it can be without dropping a detail
   that matters, however many pull requests the pieces come to. A section with nothing new says so in a line and
   cites the doc above.
2. **Check your own draft** as in the loop, section by section. The level rules bind inside one draft as they do
   across turns: a rule doesn't appear in the path, a schema doesn't appear in a rule.
3. **If it outgrows the conditions** while you write (it can no longer be read and decided in one go, or keeping
   it short means leaving out a rule, a state or a flow; a new actor; a choice costly to reverse; a call whose
   answer changes another section), stop at the section where it did. Keep the sections above it,
   hand those off for review, and go on step by step. Say that the path changed and why.
4. **No reviewer** unless the user asks for one. Then it gets the whole doc and the levels of all seven steps.
5. **Commit and hand off:** the whole doc in the reply, what you assumed, the limits left open, and every
   owner's call in one AskUserQuestion, your recommendation first, ordered from the golden path down so an answer
   high up is read before the ones it could change.
6. **When the owner answers,** apply the changes from the top section down, commit, say what changed, and stop for
   their review as in the loop. When they say to go on, set the header to agreed, commit, and go to Finish. A short
   design finishes as a feature does. When the pieces come to one pull request, the report hands the whole doc to
   `/implement`, and its Stages section is that one piece.

## 4. The reviewer

A fresh general-purpose subagent with `model: "opus"`, read-only. It gets the step's section, the agreed sections
above it, the brief, the docs of the levels above with any doc that
defines contracts between subsystems, and the rules. It does not get the conversation, your reasons, the Parked list or
the code.

```
Review step <N> (<name>) of the design in <path>, section "<heading>". Read only.

## What is given
The brief (the doc's opening, from its intro to Concepts) and the sections before "<heading>" are agreed. <For a
subproject, a feature or a surface: and <the product.md, ux.md and architecture.md of the levels above, and the doc that
defines the contracts between subsystems, if any> as they stand.> Take them as given, and report a statement here that
contradicts one of them. Nothing else constrains this design: no organisation, legacy system, migration, compliance
regime, scale or process that isn't written there.

## The level
This step decides: <the row's "Decides">. It does not decide: <the row's "Not here">.

<"Staying at the level" from product.md, verbatim, with "Reviewing a step">

## How to review
Read ${CLAUDE_PLUGIN_ROOT}/engineering/review.md and follow its Rules, "What to look at" for a design ("The design
of the solution", then "A design"), and its
Rating, within this step's level. The kinds of finding and the caps are the ones above.

## Report
At most seven findings, highest priority first, each with: the priority, the statement quoted, the kind
(contradiction, gap, ambiguity, unneeded), what is wrong in one or two sentences, and the smallest change to this
section that fixes it. Then at most three parked lines. If you find nothing, say so; don't pad the list.
```

Drop a finding that fails the test (its fix belongs to a lower level) even if it is true; if it's worth
remembering, it becomes a Parked line.

## 5. Finish

After the owner agrees step 7, or a short design as a whole:

1. **Place what is permanent,** in the docs Start's table named, by product.md's "Where it lives" and docs.md's
   shapes and bars. Apply the bars yourself, and when in doubt leave it in the track's doc.
   - **A product:** the pitch, the core commitments and the core expectations into product.md; the users, the job
     of each interface, the core flows and what holds across interfaces into ux.md, never the wireframes or a
     screen's states; the concepts, rules, parts and contracts into architecture.md; and into decisions.md only the
     choices that pass its three tests. A repository with no docs layout yet gets it from docs.md's "Setting up a new repository" in
     the same change.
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
2. **In a repository that tracks its work outside the repository,** this replaces the split below. The doc stays
   one file, `work/<name>.md`: its header line has no status, each core commitment keeps its number and a one-line
   title beside a pointer to product.md, and the Ideas section is removed once its lines are in the tracker. The Stages section stays as
   designed, pieces and what done means, with no item keys and no line saying the pieces are tracked. What goes
   to the tracker, following docs.md's "Work tracked outside the repository": an item for each piece of stage 1,
   with what done means and where the design is, blocked by the piece it waits for; one for stage 2; one for each
   Idea. Ask before adding any: list them in one AskUserQuestion, one line each, after the pull request is up, and
   add only the ones the owner confirms. A session nobody is talking to adds none and lists them in the pull
   request's description. If the design was started from an existing item, comment on it that the design is
   agreed and which piece is first. If the tracker can't be reached in this session, leave the Ideas section out
   all the same and list every item in the pull request's description and the report, ready for the owner to
   add. Then go to step 4 of this list.
3. **Otherwise split the doc in two,** in docs.md's shapes. Rename the design doc to `work/<track>-design.md` with
   `git mv`: the design's sections as they are, each core commitment kept as its number and a one-line title beside a
   pointer to product.md,
   then Parked and Ideas; its header links to the track's doc and has no status. Then write
   `work/<track>.md` as the track's doc: a few lines on what it is and why, a Progress list with stage 1's pieces
   as unticked boxes, each with what done means, stage 2 as the lines under it, and one line linking to the
   design. Give the design doc its own row in the index, and set the track's line in the tracker to "Stage 1,
   piece 1 next". A design under about three hundred lines stays in the track's doc, under its Progress.
4. **Write it up for its readers,** by `${CLAUDE_PLUGIN_ROOT}/engineering/design/write-up.md`. The brief is already
   the opening: check it against what the later steps decided, so its terms, measures, risks, scope and
   dependencies still hold. Each Open for now line is restated as the default taken now with what would reopen it,
   and the rest reads on its own, with no team named as doing or owning the work. A design without a brief gets its
   opening written as `/design-finalize` does: the sections before the golden path become one prose opening, and
   the Concepts move up to it.
5. **Read it as a stranger.** Go through `git diff origin/<default>...HEAD` in full, every file the branch adds or
   changes, as someone who knows only this repository. Remove or rewrite:
   - a mention of this skill or another one (`/design`, `/implement`), of the plugin they come from, "the base", "the knowledge
     base" or "the method", and any path outside the repository;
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
   what was designed, the value in two lines and how we'll know it worked, the golden path, the parts and the
   contracts between them, the choices made with their alternatives, the
   expectations with their numbers, what is out, stage 1's pieces and when stage 1 is done, and every point added
   to product.md or decisions.md,
   named, so the owner can strike one. Follow the session's attribution rules, and `write-like-human` if available.
8. **Report:** the PR link, the branch and where it is checked out (the current working copy or the worktree's
   path), and the first piece of stage 1 as the thing to hand to `/implement`. Don't start it.
