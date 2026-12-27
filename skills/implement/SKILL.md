---
name: implement
description: >-
  Use when the user runs /implement, or asks to implement, build, add, or fix
  something in a codebase: "implement X", "build the next step", "add support
  for Y". Runs one implementation loop, sized to the change: understand the
  problem, agree a brief with the user (what, why, the scope, the approach)
  unless the task already came with one, write a short spec the user can
  review, then the instructions that settle the behaviour and the edge
  cases for the implementer, have a fresh subagent cut what those don't
  need, ask the user only the product calls they can't settle, hand them to
  a Sonnet implementation subagent that makes every required check pass,
  have an Opus reviewer subagent review the change and its fixes until a review finds
  nothing worth fixing, then open a pull request to the default branch. A
  small change takes a short path: no spec, short instructions, no
  challenge, one review.
argument-hint: "<what to implement>"
user-invocable: true
---

# One implementation loop

$ARGUMENTS

You coordinate. You own understanding the problem, the brief, the spec, the
instructions for the implementer, the questions,
judging review findings, small fixes, and the pull request. Subagents do the
implementation (one Sonnet implementer, from your instructions, kept for the
fixes), the challenge to the instructions (Opus, once) and the reviews (one Opus reviewer,
kept for every round). Keep the user posted with one short line at each
step: scope and path set, brief agreed, spec and instructions written (with
their paths), challenge cut X,
worktree ready, implementing, review round N found X, PR opened.

## 1. Understand the problem

Read enough to know what is being asked and where it fits:

- The project instructions (`CLAUDE.md`, `AGENTS.md`) and the design,
  requirements and tracking docs they point to. When the work is a piece of
  a track (`docs/dev/work/<track>.md`, or where the repository keeps its
  work docs), that doc holds its design and says
  what done means. When the project tracks its work in a tracker outside
  the repository (its `CLAUDE.md` says so), the piece is an item there: read
  it, mark it started, and take what done means from it.
  If the project has engineering principles, read them;
  the spec, the instructions and both subagents must follow them.
- The code the change touches: the modules, their callers, their tests, and
  the components and helpers that already do something similar.
- How the project checks a change: the README, `CLAUDE.md`, and the CI
  workflows that run on pull requests. List every check (formatters, linters,
  type checks, test suites, generated-file drift checks), with its command.

Then decide the scope of this iteration: what is in, what is out, and what
done means. If the request is bigger than one reviewable PR, take the first
coherent slice and say what is left for later. When it is several pull
requests whose shape should be agreed before any of them is written, stop,
say so and suggest `/build-in-pieces`; in an unattended run, switch to it
yourself. When the request is a piece of a
spec approved there, the piece is the scope and the spec's design is given.
When what the change should do is itself open (who it's for, the flow, the
rules, more than a call or two for the owner), stop and suggest `/design`,
which has a short path for a design this size; in an unattended run, ask
the owner.

Then pick the path, and say which in the scope line:

- **Short path,** when all of this holds: one concern in a handful of files,
  around 150 changed lines or fewer with its tests; no new concept, state,
  command, endpoint, schema, migration, stored format or dependency; nothing
  in access control, sign-in, money or data integrity; and the request
  settles the behaviour, with no call the user would want to make.
- **Full path** otherwise, and when in doubt.

The short path is the same loop with less in it, marked "Short path" in the
steps below: a brief of a few lines, no spec, short instructions, no
challenge, one review. If the change outgrows
the conditions while it is built, carry on as the full path from the step
you are at.

## 2. Agree the brief

Before anything else is written, agree what is being built. Most of what goes wrong in a
change goes wrong here, and it is the cheapest place to fix it.

Read `${CLAUDE_PLUGIN_ROOT}/engineering/documents/brief.md` and
`${CLAUDE_PLUGIN_ROOT}/engineering/discretion.md`
and `${CLAUDE_PLUGIN_ROOT}/engineering/effort.md`, and write the
brief for this change in its shape: what it does and why, what is in and
out of scope, the approach in a few sentences, what you assume, the risks
for the owner to accept, and what the owner can check when it's done. A few
paragraphs; a few lines on the short path. Save it as `<name>-brief.md` in
the session's scratchpad directory.

Put its whole text in the reply, with its path, the calls you made and the
assumptions you are least sure of, numbered, your recommendation first.
Then stop. Go on only when the owner says yes to the text: answers go in,
you say what changed, and you ask again.

- **It came with the work:** when the task's definition and the project's
  context already answer the brief's questions, that is the brief, and the
  owner agreed to it by giving the work. Write no new one and ask for no
  review: say in a line what you are taking as the brief, and go on. When
  some answers are missing, ask only for those.
- **Already agreed:** when the change is a piece of an approved spec, or a
  work item of an approved work plan, its entry there, with the brief above
  it, is its brief.
  A brief the owner agreed earlier for this change is given too.
- **Nobody in the session,** and a brief had to be written: put it on the
  task the work came from, as a question, and stop there, as brief.md says.
- **When building shows the brief is wrong,** at any later step: stop, change
  the brief, and get a yes to the change before going on.

## 3. Write the spec and the instructions

Two documents, for two readers.

**The spec** is for the owner: how the change is built, at the level they
would review. Write it in the shape of
`${CLAUDE_PLUGIN_ROOT}/engineering/documents/spec.md`, as a spec of one
piece, starting from the agreed brief: the small design of the change, the
behaviour that matters and the decisions. Save it beside the brief, give
the owner its path and a few lines on it, and go on. Don't wait for
approval: the brief was agreed. If the owner asks to review it, stop until
they have said what to change.

Write no spec when the change is a piece of an approved spec, which is its
spec already, and on the short path, where the brief says enough. A work
item of a work plan has its design given, and its spec says only how this
change is built inside it.

**The instructions** are for the implementer, which starts with no context,
runs on a cheaper model, and can't ask you anything. Everything it would
have to guess, you decide here. Write them in the shape of
`${CLAUDE_PLUGIN_ROOT}/engineering/documents/implementation-instructions.md`,
from the brief and the spec, to a file beside them, and give the user its
full path.

**Short path:** the short instructions that file gives for a small change.

## 4. Challenge the instructions

Instructions written by walking every axis grow: a behaviour for each state, a
guard for each edge case, a test for each guard. You wrote it, so you are the
wrong one to trim it. Before anyone builds it, a fresh reader tries to cut it.
**Short path:** skip this step.

Start one fresh general-purpose subagent with `model: "opus"` and wait for
its result. It is quick: it reads the instructions and the code they name, and
runs nothing.

```
Read the brief at <brief path> and the instructions at <instructions path> for a change in
<repo path>. The owner agreed the brief: take it as given.

Your only job is to find what these instructions can drop and still fully meet the
brief. Don't look for what is missing.

Read <project instructions and principles docs> and the code the instructions name,
far enough to know what the existing code already does and which cases real
callers and real data can reach. Read only. Don't run checks.

Question every behaviour statement, edge case, limit, new type, helper,
option, setting, layer, test, and migration or compatibility path:
- What in the brief, the project's rules or today's behaviour requires
  it? "It might be needed later" is not a requirement.
- Can the case be reached? Name the caller or the data that reaches it, or
  say there is none.
- What happens if it is left out and the plain code runs? If the result is
  right, or an error surfaces clearly, or the framework or existing code
  already deals with it, it can go.
- Is there a smaller way: an existing helper or behaviour, deleting code
  instead of adding it, the one case instead of a general mechanism?
- Does it limit what the user or the feature can do (an allow list, a
  narrowed permission, a cap, a timeout, a refusal) without the request
  asking for that? Unless going without it risks something that can't be
  undone or that reaches someone other than the owner, it is a cut: the
  open version ships, with a note of what to tighten after it has been
  used. A general rule such as "deny by default" doesn't make it a
  requirement; a rule that names this case does.

Also say whether a simpler approach to the whole change would meet the
brief.

## Report
Cuts, biggest saving first. For each: the item, the evidence in the
code that it isn't needed, and what replaces it, if anything. Then the
simpler approach, if there is one. Don't list what you would keep. If there
is nothing to cut, say so plainly.
```

Judge each cut against the code, as you would a review finding, and apply
the ones that hold. A cut item moves to the instructions' scope as left out on purpose, with
the reason in Decisions, so the reviewer and the user can see it was a
choice. A rule in the project's principles counts as a requirement: keep
what it asks for, and if the rule looks too heavy for this project, say so
in the final report instead of breaking it. One round; don't send the
trimmed instructions back.

## 5. Questions

Go through the marked decisions, in the spec and in the instructions, that
the brief didn't settle. Ask the user about the ones where a
reasonable person who knows the codebase could pick another option and the
user would care: where a control lives, what happens on an edge case, what is
left out, any limit the request didn't ask for that the instructions still keep.
Which those are, and how to ask, is in
`${CLAUDE_PLUGIN_ROOT}/engineering/discretion.md`: don't ask what the
request, the code, the docs or a sensible default settles.
Ask everything in one AskUserQuestion, your recommended option first, and put
the answers into the document each belongs to.

Then post a short message: the scope, the paths of the spec and the instructions, what the challenge cut,
the assumptions you kept, and what is left out. Don't wait for approval unless
you asked a question.

## 6. Prepare the worktree

Work in a fresh worktree off the latest default branch, unless the request
says otherwise ("on this branch", "in this worktree", "on top of the changes
above"). Then use what it names, and never `main` or `master` itself.

1. `git fetch origin`, so the worktree starts from the latest
   `origin/<default>`.
2. If the session is already in a worktree from an earlier task, leave it
   with ExitWorktree (`keep`).
3. EnterWorktree (load it with ToolSearch if it isn't loaded) with a short
   kebab-case name for the change. It creates the worktree and its branch
   off `origin/<default>` and moves the session into it. Check that `HEAD`
   is the tip of `origin/<default>`.
4. Note the base commit (`git merge-base HEAD origin/<default>`) so diffs are
   measured against it. From here, every path you give a subagent is the
   worktree's.

## 7. Implementation subagent

**Short path:** the same, with the short instructions. A change of a few lines that
you would finish sooner than you could brief it, you make yourself in the
worktree, run the checks and commit.

Start one general-purpose subagent with `model: "sonnet"` and wait for its
result. Its prompt is the agreed brief, the spec when there is one and the
instructions, verbatim, plus the rules and
the report format.
It must stand on its own: no references to this conversation.

```
Implement <one-line goal> in <worktree path>, on branch <branch> (base
<commit>). Work only in that directory.

<the brief, verbatim>

<the spec, verbatim, when there is one>

<the instructions, verbatim>

## Rules
- Read <project instructions and principles docs> first and follow them.
- Build what the instructions say, and no more: no handling for a case the instructions
  don't name, and no option, fallback, wrapper or abstraction they don't ask
  for. If the existing code already does something the instructions ask you to build,
  use it and report that under Deviations. Where the instructions are silent, follow
  the nearest existing pattern in the codebase. Where the instructions turn out wrong
  or impossible, choose the closest option that keeps its intent, and report
  it under Deviations. Don't widen the scope; no unrelated refactors.
- While iterating, run the narrowest check that covers what you changed (one
  test file, one crate). Run the full required set once, before you hand
  back: <list of checks with commands>. Every one must pass. Don't skip or
  weaken a check, a test or a lint rule to make it pass. If one can't run
  here (a missing service, say), say so.
- Commit on the branch with clear messages. <If the session's git
  instructions give an attribution line for commits, quote it here: "End
  each commit message with the line: …".> Don't push.

## Report back
1. Summary: what you built and how it works.
2. Changes: files changed; any new API, schema, migration or config; and
   anything you added that the instructions didn't ask for, with the reason.
3. Deviations from the instructions, and why.
4. Gotchas: anything surprising, fragile or easy to get wrong.
5. Checks: each command and its result.
6. Follow-ups you noticed but left out of scope.
```

When it returns, check the report against the code: read the diff (`git diff
<base>...HEAD`) against the instructions' behaviour statements, and rerun any check
whose result is missing or unclear. Look as hard for what is there and wasn't
asked for as for what is missing. If something is incomplete or a check fails,
send the same subagent back (SendMessage) with what's missing, or finish it
yourself if it's small. Keep its ID: it does the larger fixes in step 9 too,
with the instructions and the code already read.

## 8. Review subagent

One reviewer does every round. For the first round, start a fresh
general-purpose subagent with `model: "opus"` and wait for its result; for
each later round, send the same one back (SendMessage) with the delta text
from the brief below. It has read the codebase and its own findings, so a
later round costs it only the new commits. Never use the subagent that
challenged the instructions as the reviewer: it has seen them. Start a new
reviewer, with the full brief plus the delta text, only when the first can't
be reached any more, or when the fixes replaced the approach and the change
deserves eyes that haven't seen the old one.

**Short path:** one review, and no reviewer at all for a change with no
behaviour in it (docs, comments, a rename the compiler checks): there you
read the diff yourself.

Give it what a good PR description gives a reviewer: the
problem, what the change does, the scope, what's left for later and what was
left out on purpose, and constraints from the project or the user. An
acceptance criterion goes in only if you'd put it in a PR description ("works
in both builds"). Don't give it the spec, the instructions, the edge-case list, the
implementer's report, or the reasons for the design: a reviewer told what to
look for misses what's not on the list.

```
Review the change on branch <branch> in <worktree path> against <base commit>
(`git diff <base>...HEAD`). Review it the way a staff+ engineer reviews a PR
from a teammate.

## Context
<the problem and why it matters; what the change does; the scope, what is
deliberately left for later and what was left out on purpose; constraints
from the project or the user>

## How to review
- Read ${CLAUDE_PLUGIN_ROOT}/engineering/review.md and follow it: its Rules,
  "What to look at" for a code change ("The design of
  the solution", then "A code change"), Rating and "Giving the feedback".
- Read <project instructions and principles docs> first. Judge the change
  against them, and against <the files of ${CLAUDE_PLUGIN_ROOT}/engineering/ that
  apply> where they're silent.
- These checks passed on this commit: <list>. Don't rerun them. Run a check
  only to reproduce a bug you suspect.
- Read only. Don't edit files, commit or push.
<for round 2 and later, sent to the same reviewer: "Since your review,
these commits landed: <commits>. Read them in the context of the code they touch and check that
each fix is complete and introduces nothing new. Re-read the rest of the
branch only where a fix could interact with it. Already considered and
declined: <finding: reason>. Don't raise these again unless you think the
reason is wrong; then say why.">

## Report
In the shape of review.md's "Giving the feedback": the verdict, then the
findings, highest priority first, each as "One finding" says with `path:line`,
then one line per area you checked and found sound, no more.
```

## 9. Fix and repeat

Judge every finding yourself against the code. The reviewer can be wrong, and
it can rate too high; re-rate on review.md's Rating if it did.

- Fix each finding you agree is important or worth the time. Do small fixes
  yourself. Send larger ones to the implementer from step 7 (SendMessage):
  each finding verbatim, your decision where it differs from the suggested
  fix, "keep to these fixes", and the same checks and report. If it can't be
  reached any more, start a fresh general-purpose subagent with
  `model: "sonnet"` and give it also the branch and base, the project
  instructions to read, and the Rules and Report back sections from step 7.
- Decline a finding whose scenario no real caller or data reaches, however it
  is rated. A fix that would add a limit nobody asked for follows the rule in
  the instructions' Decisions: leave it out and note it as a follow-up, or ask the
  user; don't add it on a reviewer's word. Where two fixes would do, take the
  one that removes code or adds less. A fix is the smallest change that closes
  the finding, not a new mechanism around it.
- Decline the rest, and note the reason for each.
- Run the required checks again, and commit the fixes.

Then decide whether to run another round:

- **Stop** when a review finds nothing worth changing.
- **Stop** when every finding in the round was P3 or a nit, whether you fixed
  them or not. Don't start another review for those.
- **Otherwise** send the reviewer back (step 8) for a delta round: the
  commits since its last review, and the declined list.
- **Short path:** no second round, unless the review found a P0 or a
  P1; then one delta round on the fix, and stop.
- After 5 rounds, stop and tell the user what keeps coming up instead of
  looping further.

## 10. Open the pull request

The rules for handing a change to review are in
`${CLAUDE_PLUGIN_ROOT}/engineering/workflow.md`, under "Before a change goes to
review": measure the change and ask before splitting it, and watch the checks
after the push. Follow them here.

1. Bring the branch up to date, since the default branch may have moved while
   the work was done: `git fetch origin`, then `git merge origin/<default>`.
   If it brings nothing in, go on. If it conflicts, resolve the conflicts
   yourself, keeping the intent of both sides, and read each conflicted file
   end to end afterwards.
2. Make sure every required check passes on the final commit. If the merge
   brought anything in, run the full set again: the other changes can break
   this one without a single conflict.
3. Push the branch: `git push -u origin <branch>`.
4. Open a PR to the default branch (`main` or `master`) with `gh pr create`.
   If the repo has a PR template, use its sections. Otherwise write: what
   changed and why, how it works (key decisions and trade-offs), what's left
   for later, and testing (the checks that passed). Mention gotchas a reviewer
   should know, and name any entry added to the product or decisions doc so
   the owner can strike it. Follow the project's attribution rules. If a
   writing skill such as `write-like-human` is available, follow it for the
   title and description.
5. Report to the user: the PR link, the worktree path, a short summary, the paths of the brief, the spec and the
   instructions, deviations from the instructions, gotchas, review findings you declined and why, and follow-ups.
