---
name: implement
description: >-
  Use when the user runs /implement, or asks to implement, build, add, or fix
  something in a codebase: "implement X", "build the next step", "add support
  for Y". Runs one implementation loop, sized to the change: understand the
  problem, write an implementation spec that settles the behaviour and the
  edge cases, have a fresh subagent cut what the spec doesn't need, ask the
  user only the product calls the spec can't settle, hand the spec to a Sonnet
  implementation subagent that makes every required check pass, have an Opus
  reviewer subagent review the change and its fixes until a review finds
  nothing worth fixing, then open a pull request to the default branch. A
  small change takes a short path: a short spec, no challenge, one review.
argument-hint: "<what to implement>"
user-invocable: true
---

# One implementation loop

$ARGUMENTS

You coordinate. You own understanding the problem, the spec, the questions,
judging review findings, small fixes, and the pull request. Subagents do the
implementation (one Sonnet implementer, from your spec, kept for the fixes),
the challenge to the spec (Opus, once) and the reviews (one Opus reviewer,
kept for every round). Keep the user posted with one short line at each
step: scope and path set, spec written (with its path), challenge cut X,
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
  the spec and both subagents must follow them.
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
rules, more than a call or two for step 4), stop and suggest `/design`,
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
steps below: a short spec, no challenge, one review. If the change outgrows
the conditions while it is built, carry on as the full path from the step
you are at.

## 2. Write the spec

The implementer starts with no context, runs on a cheaper model, and can't
ask you anything. Everything it would have to guess, you decide here. Write
the spec to a file outside the repo (the session's scratchpad directory) and
give the user its full path.

The spec is as long as the change needs: a one-file change gets a page, a
redesign gets several. Every section stays; a section can be one line.

**Short path:** half a page. Goal, Scope, Behaviour, Tests, Checks and
Decisions; the other sections only when they have something to say. In
Behaviour, walk only the axes the change touches and don't list the rest.
With no challenge to follow, ask its questions yourself as you write: what
requires this, can it be reached, what happens without it.

1. **Goal and why.** One line each: the change, and the problem it solves for
   whom.
2. **Scope.** In, out, and left for later. Name what must not be touched.
   What the design lists as out, not core or open for now stays out, even
   where it would be easy to add.
3. **Behaviour.** What the user sees and can do, as checkable statements.
   Walk the change along every axis the project has. The walk is there to
   find what the change breaks, not to collect things to build: on each
   axis, first ask what the most direct implementation already does there.
   - every layout or width (phone, tablet, wide) and every build or
     deployment mode;
   - every role and permission state, including read-only and archived;
   - data states: loading, empty, error, a failed refresh with data already
     shown, stale data, a version conflict;
   - input states: an unsaved draft when something else saves, refetches or
     remounts; where focus goes after save, cancel, remove and close; keyboard
     and touch targets;
   - persistence and compatibility: data stored before the change, old links
     and URLs, migrations, generated files, other tabs and sessions;
   - cost: requests or work added per user action.
   An axis that doesn't apply gets one line saying so. So does an axis
   where the direct implementation is already right or good enough: say
   what happens, and that nothing is built for it. A case earns its own
   handling only when a real caller or real data can reach it and the plain
   behaviour would be wrong in a way the user would notice.
4. **Edge cases.** The ones the walk turned up that need handling, each with
   its chosen behaviour and the path that reaches it. A case nothing can
   reach yet is left out, and so is one where the error already surfaces
   clearly.
5. **Implementation notes.** Files to change; components, hooks, helpers and
   patterns to reuse, by path; what not to create; what becomes dead and must
   be deleted; generated files to regenerate. Each new type, helper, option,
   setting or layer names the requirement it serves. Prefer changing or
   deleting existing code to adding beside it.
6. **Tests.** Each test to add or change, by file, with the scenario it
   proves. Every behaviour this change adds or changes, and that can fail,
   should have one, at the lowest level that proves it. No test for what the
   change leaves alone.
7. **Docs.** Each doc the project keeps current that this change makes
   wrong, by file and section. The piece's box in its track's Progress
   list gets ticked, or its entry leaves the tracker's Next; the track's
   last piece dissolves the doc as the project's rules say. In a project
   that tracks its work outside the repository, no file holds status: the
   pull request's link goes on the piece's item as a comment, and a
   follow-up becomes an item there, or a line in the PR description when
   the tracker can't be reached. No file, code comment, test or commit
   message names an item or says something is tracked there: the
   repository has to read without the tracker. Nothing goes
   into the product or decisions doc unless it passes the bar the project
   sets for it: a choice made here usually belongs in a code comment or the
   PR description, and one that does pass is listed in section 9.
8. **Checks.** The required checks from step 1, with commands; the setup a
   fresh worktree needs first (installing dependencies, building a binary the
   tests start); and the order: the narrowest check that covers the current
   edit while iterating, the full set once before handing back.
9. **Decisions.** Every call you made by assumption, with the option chosen
   and why. Mark the ones a product owner might make differently.
   A limit nobody asked for is always one of those: an allow list, a
   narrowed permission, a cap, a timeout, a refusal, a confirmation, a mode
   switched off. The default is to leave it out, ship the open version, and
   write down what to tighten once the feature has been used (a follow-up
   in the tracker or in the PR). Tuning a limit against real use is cheap;
   guessing it up front costs rounds of loosening. Put a limit in the first
   version only when going without it risks something that can't be undone
   or that reaches someone other than the owner: lost data, a leaked
   secret, another person's access. Then mark it, and it becomes a question
   in step 4.

## 3. Challenge the spec

A spec written by walking every axis grows: a behaviour for each state, a
guard for each edge case, a test for each guard. You wrote it, so you are the
wrong one to trim it. Before anyone builds it, a fresh reader tries to cut it.
**Short path:** skip this step.

Start one fresh general-purpose subagent with `model: "opus"` and wait for
its result. It is quick: it reads the spec and the code the spec names, and
runs nothing.

```
Read the spec at <spec path> for a change in <repo path>. The request, in
the owner's words: "<the request>".

Your only job is to find what this spec can drop and still fully meet the
request. Don't look for what is missing.

Read <project instructions and principles docs> and the code the spec names,
far enough to know what the existing code already does and which cases real
callers and real data can reach. Read only. Don't run checks.

Question every behaviour statement, edge case, limit, new type, helper,
option, setting, layer, test, and migration or compatibility path:
- What in the request, the project's rules or today's behaviour requires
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
request.

## Report
Cuts, biggest saving first. For each: the spec item, the evidence in the
code that it isn't needed, and what replaces it, if anything. Then the
simpler approach, if there is one. Don't list what you would keep. If there
is nothing to cut, say so plainly.
```

Judge each cut against the code, as you would a review finding, and apply
the ones that hold. A cut item moves to Scope as left out on purpose, with
the reason in Decisions, so the reviewer and the user can see it was a
choice. A rule in the project's principles counts as a requirement: keep
what it asks for, and if the rule looks too heavy for this project, say so
in the final report instead of breaking it. One round; don't send the
trimmed spec back.

## 4. Questions

Go through the marked decisions. Ask the user about the ones where a
reasonable person who knows the codebase could pick another option and the
user would care: where a control lives, what happens on an edge case, what is
left out, any limit the request didn't ask for that the spec still keeps.
Don't ask what the request, the code, the docs or a sensible default settles.
Ask everything in one AskUserQuestion, your recommended option first, and put
the answers into the spec.

Then post a short message: the scope, the spec's path, what the challenge cut,
the assumptions you kept, and what is left out. Don't wait for approval unless
you asked a question.

## 5. Prepare the worktree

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

## 6. Implementation subagent

**Short path:** the same, with the short spec. A change of a few lines that
you would finish sooner than you could brief it, you make yourself in the
worktree, run the checks and commit.

Start one general-purpose subagent with `model: "sonnet"` and wait for its
result. The brief is the spec, verbatim, plus the rules and the report format.
It must stand on its own: no references to this conversation.

```
Implement <one-line goal> in <worktree path>, on branch <branch> (base
<commit>). Work only in that directory.

<the spec, verbatim>

## Rules
- Read <project instructions and principles docs> first and follow them.
- Build what the spec says, and no more: no handling for a case the spec
  doesn't name, and no option, fallback, wrapper or abstraction it doesn't ask
  for. If the existing code already does something the spec asks you to build,
  use it and report that under Deviations. Where the spec is silent, follow
  the nearest existing pattern in the codebase. Where the spec turns out wrong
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
   anything you added that the spec didn't ask for, with the reason.
3. Deviations from the spec, and why.
4. Gotchas: anything surprising, fragile or easy to get wrong.
5. Checks: each command and its result.
6. Follow-ups you noticed but left out of scope.
```

When it returns, check the report against the code: read the diff (`git diff
<base>...HEAD`) against the spec's behaviour statements, and rerun any check
whose result is missing or unclear. Look as hard for what is there and wasn't
asked for as for what is missing. If something is incomplete or a check fails,
send the same subagent back (SendMessage) with what's missing, or finish it
yourself if it's small. Keep its ID: it does the larger fixes in step 8 too,
with the spec and the code already read.

## 7. Review subagent

One reviewer does every round. For the first round, start a fresh
general-purpose subagent with `model: "opus"` and wait for its result; for
each later round, send the same one back (SendMessage) with the delta text
from the brief below. It has read the codebase and its own findings, so a
later round costs it only the new commits. Never use the subagent that
challenged the spec as the reviewer: it has seen the spec. Start a new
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
in both builds"). Don't give it the spec, the edge-case list, the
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
- Read <project instructions and principles docs> first. Judge the change
  against them, and against <the files of ${CLAUDE_PLUGIN_ROOT}/engineering/ that
  apply> where they're silent. A finding that rests on a rule names it.
- Read the changed code in the context of the whole codebase: callers,
  wiring, tests, migrations and config. Never review from the diff alone.
- Look for: correctness and logic bugs; missed cases and other paths where the
  problem still happens; whether this is the right design and the right layer;
  concurrency, transactions and data integrity; security and access control;
  API and schema compatibility and migrations; performance; error handling;
  tests that would catch the main ways this can fail; code that duplicates
  something that exists; docs that are now wrong.
- Look as hard for what should come out as for what is missing: a guard for
  a state the types or an earlier check already rule out, a fallback that
  hides a failure, an option or setting nothing sets, an abstraction with
  one use, a compatibility path for data or callers that don't exist, a
  test of something the change doesn't touch. Ask whether a smaller change
  would do the same job.
- A finding that asks for more code (a guard, a fallback, a case, a test)
  must name the real caller or data that reaches the scenario. If nothing
  reaches it today, it isn't a finding.
- A finding that asks to restrict what the user or the feature can do must
  name the harm and who it reaches. "It could be misused" is not a finding
  when the one who could misuse it is the owner running their own tool.
  Equally, a limit the change adds that the context doesn't ask for is a
  finding.
- These checks passed on this commit: <list>. Don't rerun them. Run a check
  only to reproduce a bug you suspect.
- Verify each finding in the code before you report it. Don't report style
  preferences the project's linters and conventions don't ask for.
- Read only. Don't edit files, commit or push.
<for round 2 and later, sent to the same reviewer: "Since your review,
these commits landed: <commits>. Read them in the context of the code they touch and check that
each fix is complete and introduces nothing new. Re-read the rest of the
branch only where a fix could interact with it. Already considered and
declined: <finding: reason>. Don't raise these again unless you think the
reason is wrong; then say why.">

## Severity
Rate each finding on this scale, and never above it:
- blocker: must not merge. Data loss or corruption, a security hole, a broken
  main path, a failing required check.
- high: the change doesn't do what it sets out to do, a bug users will hit in
  normal use, or a design in the wrong place that costs more to move later.
- medium: a bug on a less common but reachable path. Code the change adds and
  doesn't need, when taking it out would make the change clearly smaller or
  easier to follow: a mechanism, a layer, a set of cases. A missing test is
  medium only when a regression would be serious and nothing else would catch
  it, such as the test for a bug this change fixes, or a security or
  data-integrity path.
- low: docs that are now wrong (docs are never higher than low), dead code,
  duplication, a small unneeded guard or option, other missing tests, and
  rough edges a user can work around.
- nit: taste. Report it only if it's cheap to fix.

## Report
Findings first, most severe first. For each: severity, `path:line`, what is
wrong, a concrete scenario where it fails, a suggested fix, and how confident
you are. Then one line per area you checked and found sound, no more. If you
find nothing worth changing, say so plainly. Don't pad the list.
```

## 8. Fix and repeat

Judge every finding yourself against the code. The reviewer can be wrong, and
it can rate too high; re-rate on the scale above if it did.

- Fix each finding you agree is important or worth the time. Do small fixes
  yourself. Send larger ones to the implementer from step 6 (SendMessage):
  each finding verbatim, your decision where it differs from the suggested
  fix, "keep to these fixes", and the same checks and report. If it can't be
  reached any more, start a fresh general-purpose subagent with
  `model: "sonnet"` and give it also the branch and base, the project
  instructions to read, and the Rules and Report back sections from step 6.
- Decline a finding whose scenario no real caller or data reaches, however it
  is rated. A fix that would add a limit nobody asked for follows the rule in
  the spec's Decisions: leave it out and note it as a follow-up, or ask the
  user; don't add it on a reviewer's word. Where two fixes would do, take the
  one that removes code or adds less. A fix is the smallest change that closes
  the finding, not a new mechanism around it.
- Decline the rest, and note the reason for each.
- Run the required checks again, and commit the fixes.

Then decide whether to run another round:

- **Stop** when a review finds nothing worth changing.
- **Stop** when every finding in the round was low or nit, whether you fixed
  them or not. Don't start another review for those.
- **Otherwise** send the reviewer back (step 7) for a delta round: the
  commits since its last review, and the declined list.
- **Short path:** no second round, unless the review found a blocker or a
  high; then one delta round on the fix, and stop.
- After 5 rounds, stop and tell the user what keeps coming up instead of
  looping further.

## 9. Open the pull request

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
5. Report to the user: the PR link, the worktree path, a short summary, the
   spec's path, deviations from the spec, gotchas, review findings you
   declined and why, and follow-ups.
