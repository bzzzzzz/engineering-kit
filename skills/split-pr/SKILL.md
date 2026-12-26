---
name: split-pr
description: >-
  Use when the user runs /split-pr, or asks to split, break up or stack a
  change that is too big to review: "split this PR", "break this into smaller
  PRs", "make a stack out of this branch", "nobody will review this, cut it
  up". Takes a GitHub pull request, a local branch or uncommitted work, and
  rebuilds it as a set of small pull requests: independent ones side by side,
  dependent ones stacked. Finds the seams (preparation and mechanical changes
  first, isolated pieces before their use, the engine before what it runs, an
  interface with a no-op before the real implementation, a switch last), shows
  the plan and waits for approval, builds a branch per piece, proves every
  piece passes the checks on its own and that the pieces add up to exactly the
  original change, then opens draft PRs that each explain themselves and
  their place in the set. Never changes what the code does, and never touches
  the original branch or PR.
argument-hint: "[PR URL | owner/repo#number | branch] [plan only] [hints on how to cut]"
user-invocable: true
---

# Split a change into reviewable pull requests

$ARGUMENTS

A big change stays unreviewed, or gets approved unread. Rebuild it as pieces
a reviewer can each finish in one sitting, in an order that tells the story
of the change.

You are re-cutting a change, not rewriting it. The code that ends up merged
is the code the author wrote.

## Rules

- **The pieces add up to the original, exactly.** With every piece merged,
  the tree equals the source tree, byte for byte. Step 6 proves it.
- **Every piece stands alone.** On top of its parents it passes every check
  the repository runs, and it is safe to merge and ship even if nothing after
  it ever merges: behaviour is either unchanged or complete, never half on.
- **Don't improve the code on the way.** A bug, a missing test or a better
  name you notice in the source goes into the report. Fixing it here breaks
  the first rule and hides a change inside a split.
- **Temporary code is allowed.** A step may add a stub, a no-op, a shim or an
  adapter that a later step removes, when that makes the steps easier to
  read. Only the end state must match. Each such piece of scaffolding is
  named in its PR description, with the PR that removes it.
- **The source is never touched.** Not the original branch, not the user's
  working tree, not the original PR. Work in a separate worktree, on new
  branches.
- **Nothing reaches GitHub before the user approves the plan.** With "plan
  only", stop after step 4.

## 1. Take the source

Work out what is being split and against what:

- **A pull request:** `gh pr view <PR> --json
  number,title,author,body,baseRefName,headRefName,headRefOid,url,isCrossRepository`,
  then `git fetch origin pull/<number>/head`. Read the description and the
  review threads: comments already made tell you where reviewers got lost.
- **A local branch:** its tip, against the default branch unless it has an
  upstream PR that names another base.
- **Uncommitted work:** snapshot it without touching the working tree or the
  index:

  ```bash
  export GIT_INDEX_FILE=$(mktemp -u)
  git read-tree HEAD && git add -A && TREE=$(git write-tree)
  unset GIT_INDEX_FILE
  SNAP=$(git commit-tree "$TREE" -p HEAD -m "split source")
  ```

Pick a short kebab-case `<topic>`. Then make the worktree and the source the
rest of the work measures against:

```bash
git fetch origin
git worktree add <scratch>/split-<topic> -b split-source-<topic> <source commit>
cd <scratch>/split-<topic>
git merge origin/<base>          # bring the source up to date with its base
```

Resolve conflicts keeping the intent of both sides. The result, `SRC`, is
"the whole change on today's base": pieces are built from `origin/<base>`,
and `git diff origin/<base> SRC` is the change to split. `split-source-<topic>`
is local and is never pushed.

## 2. Understand the change

Read the whole diff in the context of the code around it, the way a reviewer
would: callers, wiring, config, tests. Then write down, for yourself:

- **The story.** What the change is for, in two sentences. Then the units it
  is made of: each new or changed type, function, module, endpoint, schema,
  migration, config entry, test file, doc.
- **What depends on what.** For each unit, the other units it can't compile,
  run or make sense without. This graph decides the order; a unit nothing
  else in the change needs can go anywhere.
- **What kind each unit is.** New code nothing calls yet; a change to what
  existing code does; a move, rename or reformat that changes nothing;
  generated, vendored or lock files; a fix or cleanup unrelated to the story.
- **The size,** as lines added plus removed (`git diff --numstat origin/<base>
  SRC`), split into production code, tests, and generated, vendored, lock or
  mechanical lines. Only the first two cost review time, so only they count
  towards the thresholds below.
- **The checks.** Every check that runs on a pull request, with its command
  (README, `CLAUDE.md`, the CI workflows). Note what a fresh worktree needs
  first. Note also whether CI runs on a pull request whose base isn't the
  default branch (`on.pull_request.branches`): if it doesn't, stacked PRs get
  no CI until their parents merge, and the local run is the only proof.

Split only a change of more than 900 lines of production code and tests,
added plus removed. At or under that, or when the change is one idea that
only makes sense whole, say so and stop: a split would cost reviewers more
than it saves. A better description is the fix. The one exception: a smaller
change the user asks to split because it holds things a reviewer would want
to judge separately. Then cut along those things.

When the split is your own idea and not the user's request, propose it before
planning it, as `${CLAUDE_PLUGIN_ROOT}/engineering/workflow.md` says: it pays where
other people review the change, and not where the owner is the only reviewer.

## 3. Find the seams

Go through the cuts below and take each one the change offers. They combine:
most splits use three or four. They are listed roughly in the order their
pieces land.

1. **Unrelated changes out.** A drive-by fix, a cleanup, a dependency bump
   that the story doesn't need. Each becomes its own PR off the base, outside
   the stack.
2. **Mechanical changes alone.** Renames, moves, reformatting, codemods,
   regenerated or vendored files. One PR each, that changes no behaviour,
   with the command that produces it in the description, so the reviewer
   checks the command and not the lines. Never mix a move with an edit to
   the moved code: the diff hides the edit.
3. **Preparation before the change.** Make the change easy, then make the
   easy change: extract the function the new code will share, widen a
   signature, split a module, pin today's behaviour with tests before
   touching it. Each is behaviour-preserving and worth merging by itself.
4. **Isolated pieces before their use.** A utility, a type, a parser, a UI
   component, a client for an external service: anything that can be read,
   tested and judged without knowing what will call it. It lands with its
   tests, and the description says in one line what will use it.
5. **The contract before both sides.** An API schema, a shared type, a stored
   format, generated bindings. Once it is merged, producer and consumer are
   independent PRs.
6. **The engine before what it runs.** A registry, a pipeline, a rule runner,
   a job framework lands with the smallest thing that shows it works: one
   trivial case, or only its tests. Then every handler, rule, plugin or job
   is its own PR, and they don't depend on each other.
7. **An interface with a no-op first.** Introduce the interface, implement it
   with a no-op or with today's behaviour, and thread it through the call
   sites. That PR is all plumbing and changes nothing. The real
   implementation follows as a PR that is all logic and touches no call
   site.
8. **The thinnest end-to-end path, then the rest.** One case working through
   every layer, without the options, the second input type, the batching,
   the retries. Each of those is a follow-up that is small because the path
   already exists.
9. **Expand, migrate, contract.** For a schema, a stored format or a public
   API: add the new shape beside the old; move writers, then readers; remove
   the old. Each step is deployable, and the data migration is a PR of its
   own, apart from the code that relies on it.
10. **Dark first, the switch last.** New behaviour lands unreachable: behind
    a flag that is off, a route that isn't registered, an implementation
    that isn't selected. The last PR is a few lines that turn it on, which
    is also the one line to revert.
11. **Removal last.** Deleting the old path, the flag, the compatibility
    code, once nothing reaches it.

Where things travel:

- **Tests go with the code they test,** in the same piece. A piece of new
  code with no caller yet is covered by its tests alone.
- **Docs go with the piece that makes them true.** Docs for the whole
  feature go with the switch.
- **Scaffolding** earns its place when it turns one tangled piece into two
  plain ones: the no-op in cut 7, a stub handler in cut 6, a hard-coded
  value that the next piece replaces with the real lookup. Don't add it
  where plain ordering already works.

## 4. Shape the set and get approval

Turn the seams into pieces and the dependencies into a shape.

- **Wide beats tall.** A piece that needs nothing unmerged is based on the
  base branch, can be reviewed in parallel and merged in any order. Stack a
  piece on another only when it can't pass the checks without it. Each level
  of a stack costs a rebase every time something below it changes.
- **One base per PR.** GitHub gives a pull request one base branch, so a
  piece with two unmerged parents can't be drawn as it is. Put the two
  parents in a line, in the order that reads better, and stack the piece on
  the second.
- **Size by reading time.** Aim for pieces of at most 450 lines of
  production code and tests, added plus removed. Treat it as a target, not a
  wall: a piece can run to about 550 when cutting it would split one idea or
  leave a remainder too small to stand alone, and a mechanical piece can be
  any size. Say why in the plan for any piece over 450.
- **Not to dust.** Every piece costs a review round trip. A piece that has
  no reason of its own, or that a reviewer can't judge without opening the
  next one, is merged into its neighbour. More than about eight pieces in
  one go is a sign to cut coarser, or to open the first half now and the
  rest as it merges.

Test every piece against these before showing the plan:

1. Its title says what it does without "and".
2. It builds and passes the checks on its parents, including lints for
   unused code. Where a linter rejects code that has no caller yet, order
   the pieces so it has one (its tests often count), or add the narrowest
   suppression as scaffolding and remove it in the piece that adds the
   caller.
3. Merged and shipped alone, it changes nothing users see, or it changes
   something complete.
4. A reviewer who reads only its description and its diff can approve it.
5. Every line of `git diff origin/<base> SRC` belongs to exactly one piece,
   apart from scaffolding.

Show the user the plan and wait:

- the shape, as a short tree or list: which pieces are independent, which
  stack on which;
- per piece: the title, one line on what it does and why it is separate,
  which cut it comes from, rough size, and any scaffolding it adds or
  removes;
- what you noticed in the source and left alone (bugs, missing tests);
- what happens to the original PR. The default: it stays as it is, and you
  offer a comment linking the set once it is up.

Ask in one question whether to go ahead, change the cut, or stop at the
plan. Apply what the user changes and show the plan again only if the shape
changed.

## 5. Build the pieces

One branch per piece, named `<user>/<topic>-<nn>-<slug>` (`<user>` as the
repository's branches are named, or the login from `gh api user -q .login`;
`<nn>` in landing order). Create each from its parent's
branch, or from `origin/<base>` for a root.

Build each piece's tree from `SRC`, whichever way is shortest. What counts is
the tree, not how you got there, and the source's own commits don't have to
survive:

- a whole file: `git restore --source=SRC -- <paths>` (`git rm` for a file
  the change deletes);
- part of a file: restore it from `SRC` and edit out what belongs to later
  pieces, or apply the hunks you want with `git apply`;
- scaffolding: written by hand, as little as works.

Then, for every piece, before going to the next:

1. Run the full set of checks. All pass. A failure means the cut is wrong (a
   dependency you missed), not that the check can be skipped: move the
   missing unit into this piece or reorder, and update the plan.
2. Read `git diff <parent>...HEAD` as its reviewer would, cold. If it needs
   something from a later piece to make sense, the cut is wrong.
3. Commit, usually as one commit. When the source is someone else's work,
   keep them as the author (`git commit --author`), and follow the session's
   attribution rules.

Build the last piece of a stack differently: make its tree equal to the
source, `git restore --source=SRC --staged --worktree -- .`, and read what
that leaves as its diff. It must be what the plan put there and nothing
else. Anything extra is a line an earlier piece dropped or changed; move it
to where it belongs.

## 6. Prove the split

- **A single stack:** `git diff <last piece> SRC` prints nothing.
- **Several roots or leaves:** on a throwaway branch from `origin/<base>`,
  merge every leaf branch, then `git diff HEAD SRC` prints nothing. A merge
  conflict here means two pieces you called independent aren't: stack them.
- **Each piece** passed the full checks on its own tree in step 5. If a
  lower piece changed after a higher one was built, rebase the higher ones
  (`git rebase --update-refs` from the top of the stack) and run their
  checks again.

Don't push until all three hold.

## 7. Open the pull requests

Push every branch, then open the PRs in landing order, as drafts, each
against its parent's branch (`gh pr create --draft --base <parent branch>
--head <branch>`), roots against the base branch. If the repository or the
user works with a stacking tool (Graphite, git-town, `git spr`), submit the
stack with it instead, so the tool knows the stack.

If you can't push branches to the base repository, only root pieces can be
opened there. Open those, keep the rest as local branches, and say in the
report that each opens when its parent merges.

Each description stands on its own. Use the repository's PR template if it
has one, and get these in:

- **What this piece does and why,** as if it were the only PR. Not "part 3
  of the refactor".
- **What is deliberately not here** and which PR brings it: the caller of
  this utility, the real implementation behind this no-op.
- **Scaffolding:** each temporary thing this PR adds and the PR that removes
  it, or what it removes and where that came from.
- **For a mechanical piece:** the command that reproduces it.
- **How it was checked:** the checks run locally, and a note if CI doesn't
  run on stacked PRs here.
- **The map,** the same in every PR, with this one marked. A bare `#N` in a
  list renders with its title and state, so the map stays current:

  ```
  Split from #120. Merge order, top first:

  - #201
  - #202 ← this PR (needs #201)
  - #203 (needs #202)

  Independent, any order: #204, #205
  ```

PR numbers exist only after creation: open them all, then fill the map into
every body with `gh pr edit <n> --body-file`. If a writing skill such as
`write-like-human` is available, follow it for titles and descriptions.

Don't comment on, retitle, close or convert the original PR unless the user
said to in step 4.

## 8. Report

Tell the user, briefly:

- the map with links, and which PRs can be reviewed right now;
- how the split was proven: the checks run per piece, and the empty diff
  against the source;
- scaffolding in the set, and where each piece of it goes away;
- what you noticed in the source and left alone;
- anything that needs them: the original PR, pieces not opened yet, CI that
  doesn't run on stacked PRs;
- the worktree path and the `split-source-<topic>` branch, kept so the set
  can be re-proven after review changes.

## Keeping the set alive

When the user comes back to a set this skill made:

- **A review changed a lower piece.** Commit the fix on that piece's branch,
  rebase everything above it (`git rebase --update-refs` from the top
  branch), run the checks on each rebased piece, and push with
  `--force-with-lease`. These branches are the skill's own, so rewriting
  them is expected. The diff against `SRC` is no longer empty: it should
  now show the review fixes and nothing else.
- **A parent merged.** GitHub moves the children's base to the parent's base
  when the parent's branch is deleted. After a squash merge the child still
  carries the parent's old commits; drop them with `git rebase --onto
  origin/<base> <parent's old tip> <child branch>`, then push with
  `--force-with-lease`.
- **The base moved and a piece conflicts.** Rebase from the bottom of the
  stack up, resolving each conflict in the lowest piece it appears in.
- **Mark a PR ready for review** only when the user asks. Merging is theirs.
