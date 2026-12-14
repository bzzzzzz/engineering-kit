---
name: review-pr
description: >-
  Use when the user asks to review a GitHub pull request, or to explain or
  summarize what a PR does: "review this PR", "what does this PR do", "remind
  me what's in <PR URL>". Checks the PR branch out locally, reads the change in
  the context of the whole codebase, finds stacked PRs, explains the problem,
  solution, and impact, and verifies the code: completeness, whether it's the
  right place for the fix, root cause vs symptom, bugs, new problems, test
  coverage, consumer migration, and code quality and reuse. Treats the code
  as the source of truth. On request ("in detail", "walk me through it",
  "help me understand it"), explains in depth how the change works. Read-only:
  never posts comments or reviews unless explicitly asked.
argument-hint: "<PR URL | owner/repo#number> [detailed]"
user-invocable: true
---

# Review a pull request

Work out what the PR actually does. The code is the source of truth. The PR
description and other reviewers' comments give context (motivation,
background, related work, concerns already raised), but they are often
incomplete and can drift from the code.

## Rules

- **Never review from the diff alone.** Always clone the repository and check
  out the PR branch, so you can read the changed code together with its callers,
  the configuration it depends on, and the tests.
- **Code is the source of truth.** Base what you say the PR does on code you
  read; use the description and review comments for context.
- **Read-only.** Do not push, comment, approve, or request changes unless the
  user explicitly asks.
- **Org context.** When the user's or the project's instructions name a
  repository that describes the org's systems, tools, deployment and release
  processes, and owners, use it for background. Use an existing local checkout
  if there is one, otherwise clone it to a temporary directory.

## 1. Gather PR metadata

```bash
gh pr view <PR> -R <owner/repo> \
  --json number,title,author,state,baseRefName,headRefName,headRefOid,url,body,commits,files,additions,deletions,changedFiles
```

Note the base branch, the head SHA, the commit list, and any PRs, issues, or
tickets linked in the description.

Measure the size of the PR: the number of commits, files changed, and lines
added and removed (`additions`, `deletions`, and `changedFiles` from `gh pr
view`, or `git diff --shortstat $MB...HEAD` after checkout). Split the line
counts into production code, tests, and the rest (docs, config, generated or
lock files), so a large PR that is mostly tests or generated files isn't
mistaken for a large code change.

Read the feedback other people have already left: reviews with their state
(approved, changes requested, commented), conversation comments, and inline
review threads:

```bash
gh api --paginate repos/<owner/repo>/pulls/<number>/reviews \
  -q '.[] | {user: .user.login, state, body, commit_id}'
gh api --paginate repos/<owner/repo>/issues/<number>/comments \
  -q '.[] | {user: .user.login, body}'
gh api --paginate repos/<owner/repo>/pulls/<number>/comments \
  -q '.[] | {user: .user.login, path, line: (.line // .original_line), body, in_reply_to_id}'
```

Note who said what, which concerns the author answered or addressed in later
commits, and which are still open. Check those claims against the current code
rather than trusting the thread.

Find the comments the user left earlier (reviews, conversation comments, and
inline threads by the login from `gh api user -q .login`). For each, check the
current code and the replies to decide whether it was addressed, partly
addressed, answered without a change, or still open.

Collect the status of every check and GitHub Actions run for the recorded
`headRefOid`:

```bash
gh pr checks <number> -R <owner/repo> --json name,state,bucket,workflow,link
gh run list -R <owner/repo> --commit <headRefOid>
```

Retrieve all runs, paginating or increasing the limit as needed, and verify
the checks belong to that SHA. Deduplicate overlapping jobs and group them into
passed, failed, pending, and skipped. Approval and conversation gates need no
log investigation. For other failed checks, open the log (`gh run view
<run-id> -R <owner/repo> --log-failed` for Actions runs, or the check's link
otherwise) and note the failing step and the error. Use the evidence to decide
whether each failure is caused by the change or unrelated (flaky,
infrastructure, already failing on the base branch); leave the cause unknown
when the evidence is insufficient. Note which suites ran, so step 5 can judge
what the automated testing covers.

## 2. Check out the branch locally

Use a fresh clone in a temporary directory, so the user's own working copies are
never touched:

```bash
D=$(mktemp -d) && cd "$D"
gh repo clone <owner/repo> repo -- --filter=blob:none -q && cd repo
BASE_SHA=$(gh api repos/<owner/repo>/pulls/<number> -q .base.sha)
git fetch -q origin "pull/<number>/head:pr-<number>" "$BASE_SHA"
git checkout -q "pr-<number>"
MB=$(git merge-base HEAD "$BASE_SHA")   # the point the PR diverges from its base
```

Fetch `pull/<number>/head` rather than using `gh pr checkout`: it works for
fork PRs and for head branches that were renamed or deleted.

Verify `git rev-parse HEAD` equals the recorded `headRefOid`. If it differs,
refresh the metadata and checks and reconcile the checkout to that revision
before drawing conclusions.

Look at the change with `git diff $MB...HEAD` and `git log $MB..HEAD`, then read
the code around it:

- Inspect every changed hunk in the local checkout. Read enclosing definitions,
  relevant callers, wiring, and tests until the behavior is clear.
- Find where new or changed symbols are used: callers, registrations, plugin or
  module wiring, entry points. A change that nothing calls does nothing.
- Check defaults, feature flags, and config properties that decide whether the
  new code runs and for whom.
- Read the tests that were added or changed to see which behavior the author
  expects. Treat them as a statement of intent, not as proof that the behavior
  is correct.

Delete the temporary directory when the review is done.

## 3. Detect stacked PRs

Investigate a possible stack when these signals appear:

- its base branch is not the repository's default branch (it may also be a
  release branch), or
- the description says it builds on, depends on, or follows up another PR.

Use branch relationships and ancestry to confirm an unmerged parent or a real
code dependency. Find the possible neighbors:

```bash
gh pr list -R <owner/repo> --state all --head <baseRefName> --json number,title,state   # parent
gh pr list -R <owner/repo> --state all --base <headRefName> --json number,title,state   # children
```

Identify the ancestor chain. Inspect the immediate parent's code only enough
to summarize what it provides and verify the dependencies relevant to this PR.
Inspect earlier ancestors only when needed. State how the PRs depend on each
other and whether this PR is safe to merge or release on its own. For children,
just list them and say what they add.

## 4. Understand the problem and the impact

Answer three questions, using the code and the description together:

- **Problem:** what was wrong or missing before this PR, and who ran into it.
- **Change type:** pick the one that fits best: new feature, bug fix, behavior
  change or migration, refactor, performance, dependency bump, tests/docs/build
  only, or revert.
- **Impact:** what changes for users or consumers once this ships: who is
  affected, what they will notice, and whether the default path changes. Start
  from the impact the description states, or what follows plainly from the
  code; step 5 checks it.

## 5. Verify the change

Judge the code against the problem from step 4, following
`${CLAUDE_PLUGIN_ROOT}/engineering/review.md`: its Rules, "What to look at" for a code
change ("The design of the solution", then "A code change"), and its Rating. Back each finding with the code (`path:line`), and say
how confident you are when you couldn't confirm it. For a pull request, also:

- **The impact from step 4.** Check what the description says consumers will
  notice against what the code does.
- **Tests.** Check which suites CI actually runs on this PR and whether they
  exercise the changed paths. Compare the evidence in the PR (tests in the
  diff, runs or links in the description) with what a change of this risk and
  reach needs.
- **Other repositories.** For the right place and for reuse, find the likely
  owners, dependencies and sibling repositories from the imports, the
  ownership and the organisation.

Prefer reading code and CI results over running anything locally. Build the
project or run tests in the checkout only when it's the only way to settle a
specific question, and never run anything that deploys, publishes, or changes
shared state.

## Output

Write for a busy reader who wants the gist in under a minute. Keep it short,
skip anything that isn't useful, and don't nitpick.

Target 200–300 words: two opening sentences, one verdict sentence, actionable
failing checks, one short overview paragraph, one size line, the status of
the user's earlier comments (if any), then concise critique bullets. Go over only to keep a substantive blocker. The analysis
steps above are internal, not a step-by-step report.

**Detailed overview,** only when the user asks for it: the argument
`detailed`, or a request to understand the change, explain it in detail or
walk through it. Then the Overview grows into a full explanation (see below),
as long as the change needs. The rest of the output stays as it is.

1. **Problem and solution**: one sentence each: what was wrong or missing,
   and what the PR does about it.
2. **Verdict**: one short, easy-to-parse sentence on whether it's good to
   merge and whether the expectations are met: the problem is real, the
   approach fits it, testing is sufficient, and code quality is fine. For
   example: "Good to merge: right fix, well tested." or "Needs changes:
   approach is fine, but it breaks consumers on X and isn't tested there."
3. **Failing checks**: only if checks are failing for reasons other than
   pending approvals or unresolved review conversations. Group identical
   failures into one line, with the cause and whether it's related to the
   change; say "cause unknown" when the evidence is insufficient. Leave it out
   otherwise.
4. **Overview**: a short description of the approach in plain language, with
   as few code mentions as possible. Cover how it works, the impact on
   consumers (delivery, compatibility, and whether migration is justified),
   and the stack, if any. End with one line on the size, for example "Size:
   4 commits, 7 files, +412/−18 (production +120, tests +290, docs +2)".

   **Detailed:** explain the change precisely enough that the user could
   review it line by line without getting lost. Pick what this change needs
   to be understood, and leave out what it doesn't. For example:
   - **Behaviour before and after,** on one concrete example: an input, a
     request or a user action, and what happens to it now and after.
   - **The path through the code:** from the entry point through the changed
     pieces to the result, in the order to read them, with `path:line`.
   - **A map of the change:** what each changed part does, which parts carry
     the logic and which are mechanical (renames, wiring, generated files),
     and where to start reading.
   - **New or changed types, interfaces and data:** their shape, who
     produces and who consumes them, what is stored and in what form.
   - **The key decisions:** why this approach, the obvious alternative, and
     the trade-off between them.
   - **Background:** the concepts and existing mechanisms of that part of the
     codebase the change builds on, as far as they're needed to follow it.
   - **Scope:** what the PR deliberately leaves out, and what a follow-up or
     another PR in the stack brings.

   Write it to be scanned, not read through: short sentences, nested
   bullets, and headings when there are several parts. Use a Mermaid
   diagram where a picture is clearer than words: a sequence diagram for a
   flow across components, a flowchart for branching logic, a state diagram
   for a lifecycle. Show an important path as short code or pseudocode with
   the irrelevant parts cut (`...`), rather than describing it in prose.
5. **Your earlier comments**: only if the user left comments on the PR before.
   One short bullet per comment (or group of related comments): what it asked
   and whether it was addressed, partly addressed, answered without a change,
   or still open, checked against the current code. Skip this section if the
   user left no comments.
6. **Critique**: only what's worth acting on, grouped as:
   - **Must fix**: the P0 and P1 findings. Include a `path:line` reference
     and the suggested fix.
   - **Nice to have**: the P2 and P3 findings worth the author's time.
   - **Needs testing**: what the default automated testing won't catch and
     how to check it, beyond the merge-blocking gaps already in Must fix.

   Start each finding with its priority (`P1 (high, hard)`) and number the
   findings across the groups, so the user can answer by number. Leave out
   nits. Note when another reviewer already raised a point ("also raised by @name")
   and whether the current code addresses it. Leave out empty groups, and the
   whole section if there's nothing to say. Only suggest processes, tools, or
   rollout mechanisms that you've confirmed exist; don't invent them.
