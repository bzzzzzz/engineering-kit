---
name: docs-layout
disable-model-invocation: true
description: >-
  Use when the user runs /docs-layout, or asks to set up, organise, restructure
  or clean up a repository's docs or work tracking, or to place a doc: "set
  up the docs", "the docs are a mess", "add progress tracking", "where should
  this doc go", "the README is too long", "write the user docs", "sync the
  engineering principles". Applies the docs layout from
  the engineering knowledge base (engineering/docs.md). One
  invocation does one thing: audits the docs and proposes a plan with no
  changes; sets the layout up in a repository that has none, as one draft pull
  request; carries out one step of a migration as a draft pull request; syncs
  the repository's engineering principles slice with the base; or writes one
  doc where it belongs.
argument-hint: "[audit | step N | sync | <what to set up or place>]"
user-invocable: true
---

# Docs layout

$ARGUMENTS

The content lives in the base: `${CLAUDE_PLUGIN_ROOT}/engineering/docs.md` holds the layout with a folder per reader
(`docs/user/`, `docs/operator/`, `docs/dev/`), the four rules, each doc's shape and template, the audit and migration method, the slice and its sync, and the link check. This skill is the
procedure. Read docs.md in full before anything else, every time; don't work from memory of it. Keep the user
posted with one short line at each step: mode chosen, audit done, worktree ready, writing, checks passed, PR open.

## Rules

- **Never write to the default branch.** Every change goes on a branch in a fresh worktree and arrives as a draft
  pull request, so the owner reviews it before it lands.
- **Nothing durable is lost.** A doc is deleted only after its mechanisms, choices, status and open questions have
  moved where docs.md says, and every citation of it in docs, code comments and CI workflows points at the new
  home. Check with the link check and a grep for the old name.
- **The location is the repository's.** docs.md's tree is the default for a repository with no layout. Where
  the docs already live somewhere else, under other names, in a subdirectory or beside each subproject, they stay
  there, and every path this skill names means the repository's own (docs.md, "A repository with its own
  layout"). Never propose a move to match the tree. The one exception is the base's earlier layout, `design/` at
  the root, which moves to `docs/dev/` as a migration step.
- **Missing information is a finding.** Each reader the project has is owed what docs.md says: the user a guide
  from nothing to the value, the operator a way to run it, the developer the permanent docs. An audit names what
  is missing and for whom; a set-up or a step writes it, in the repository's own layout.
- **Section names the code cites are an interface.** Keep them, or repoint every citation in the same change.
  A citation names the bare file; one that names the folder loses it whenever it is touched. Don't add
  citations to code: a comment gives its reason in its own words, and citing a doc is a judgement call (docs.md,
  Conventions, point 1). A citation that only says a doc exists can go when its doc moves.
- **Nothing outside `work/` links into it** but CLAUDE.md and the index. A citation of a doc that moves into
  `work/`, from code, the README or a permanent doc, is repointed to the permanent doc that holds the mechanism, or
  dropped.
- **Fix a stale statement; never log that it's stale.** Verify a claim against the code before moving it, and
  say in the PR what was fixed on the way.
- **Work is tracked in one place,** which rule 2 of the repository's CLAUDE.md names: `docs/dev/work/`, or a
  tracker outside the repository (docs.md, "Work tracked outside the repository"). A repository whose CLAUDE.md
  doesn't say tracks in its own files. In a repository that tracks elsewhere, nothing this skill writes puts a
  plan, progress, an open question or an idea into a file: each is an item there, or, when the tracker can't be
  reached in this session, a line in the reply and the pull request's description for the owner to add. Nor does
  a file point at one: no item key, title or link, and no "tracked in" line, anywhere but the one sentence in
  CLAUDE.md and the index. An audit reports each such pointer it finds as a leak to remove.
- **The plan outlives the conversation,** so a fresh session can pick up the next step: the track
  `docs/dev/work/docs-migration.md` with the steps as its Progress list and a line in the tracker, or a "Docs
  migration" item in the repository's outside tracker.
- **The permanent docs get the core only.** docs.md's bars for product.md, ux.md and decisions.md apply to everything
  this skill writes or moves there. What fails a bar goes where the bar says, and the PR names what was added.
- **One invocation, one of the modes below.** A step that turns out bigger than one reviewable pull request is
  split, and the split is written into the plan.

## 1. Read

1. `${CLAUDE_PLUGIN_ROOT}/engineering/docs.md`, and the base's `README.md` for what else applies.
2. The repository: `CLAUDE.md` or `AGENTS.md`, `README.md`, every doc under `docs/` (or `design/`, or wherever
   CLAUDE.md says they are), the code's layout, and how a change is checked (README, CI workflows): list every formatter,
   linter and drift check with its command, since docs changes run them too.
3. `git log` for the shape of the history: how many commits touched each doc.

## 2. Choose the mode

In this order, the first that fits; say which and why in one line.

- **Sync**, when the argument says `sync`, or the user asks to update the principles from the base.
- **Step**, when the argument says `step N`, or the plan (`docs/dev/work/docs-migration.md`, or the
  "Docs migration" item in the repository's outside tracker) has steps left.
- **Place**, when the user asks for one doc to be written, moved or placed, and the repository already follows
  the layout.
- **Set up**, when the repository has no docs beyond a README, or docs so thin that the audit would be a
  paragraph.
- **Audit**, otherwise: docs exist and there is no plan.

## 3. Audit

Read-only. Follow docs.md, "Migrating an existing repository": the audit table (lines, commits, what each doc
mixes), status in how many places, prose copies of code or generated files checked against the code, stale
statements verified against the code, references the repository can't resolve, citations from code by file, and
what is worth keeping as it is. Then by reader: which readers the project has, what the README and the docs hold
for each, and what each is missing. Then the proposal: findings, the target layout as a tree, a table of today's docs
and where each goes, the steps in order, and the calls only the owner can make.

Write the proposal into the reply, and save a copy to the scratchpad directory with its path in the reply. Then
ask the owner's calls in one AskUserQuestion, with one more question: one step per invocation, or every step in
this session with a pause for review between. Recommended options first. Stop there; the first step starts when
the user says so, and it records the agreed plan first: `docs/dev/work/docs-migration.md` with a line in the
tracker, as part of its pull request, or a "Docs migration" item in the repository's outside tracker.

A repository with `design/` at the root is on the base's earlier layout. Its proposal has one mechanical step
for the move alone: `design/` to `docs/dev/`, the index to `docs/README.md`, every link and path after it, and
each citation in code that names the folder cut to the bare file name. Thinning the README into the user's and
the operator's guides is a step of its own.

## 4. Worktree

For every mode that changes files.

1. `git fetch origin`, so the branch starts from the latest `origin/<default>`.
2. If the session is already in a worktree from an earlier task, leave it with ExitWorktree (`keep`).
3. EnterWorktree (load it with ToolSearch if it isn't loaded) with a short kebab-case name: `docs-status`,
   `docs-architecture`, `docs-sync`. Check that `HEAD` is the tip of `origin/<default>`. From here, every path
   is the worktree's.

## 5. Set up

Follow docs.md, "Setting up a new repository". Write CLAUDE.md's Docs section with the project's own homes named
in rule 1; `docs/README.md`; the core docs in `docs/dev/` from what the code
and the README already say; the user's guide when the product needs a manual and the operator's when it runs
somewhere, each with the pages it links; and the README cut to docs.md's shape. In a repository with
no code yet, architecture.md holds the stack and the layering that are decided, and the rest arrives as the
`work/` docs dissolve. Compose the principles slice (step 9). Then step 10 onwards.

## 6. Step

Follow docs.md, "Each step", for step N of the plan. Move content by the rules; drop the copies of code and name
where the fact lives instead; fix stale statements; keep or repoint the cited section names; repoint a citation of
a doc that moves into `work/` to the permanent doc that holds the mechanism, or drop it. When the step touches
engineering-principles.md, compose it as a slice (step 9). Tick the step in `work/docs-migration.md`; the last
step deletes that doc and its tracker line. With the plan in an outside tracker, comment on its item with the pull
request's link, and close it after the last step. Then step 10 onwards.

**Mechanical work goes to a subagent.** When more than about twenty citations need repointing, start one
general-purpose subagent with `model: "sonnet"` and a brief that stands on its own: the worktree path, a mapping
table of old citation to new (`design.md, Errors §3` to `architecture.md, Errors §3`), the file kinds to search, the
rule to change nothing but the citation, and the report format: each file and line changed, and any citation
that matched no row. Check its report against a grep before going on.

## 7. Sync

Follow docs.md, "Syncing the slice". Read the slice's header for the base commit. The installed plugin is a copy
without history, so use a checkout of the base's repository (`https://github.com/bzzzzzz/engineering-kit`): a local
one if there is one, otherwise a clone in a temporary directory. There, `git log --oneline <commit>..HEAD --
engineering/` says what changed, and the new text and commit come from that checkout. Nothing relevant: say so and stop, no worktree.
Otherwise compose the Shared rules part again (step 9) under the same section headings the slice already has,
keep This project as it is, and read every override against the new text: delete one whose shared rule now says
the same, repoint one whose rule moved. The PR lists the shared rules that changed, one line each. Then step 10
onwards.

## 8. Place

One doc, where docs.md says it goes: a track of unbuilt work into `docs/dev/work/<track>.md` with a row in the
index and a line in the tracker (tracked outside the repository: the design alone in the file, and an item for the track), and
no link from anywhere else; a mechanism into architecture.md; how the product is meant to be used, or how its
interfaces work together, into ux.md if it passes the bar there; a choice into
decisions.md as the next entry only if it passes the three tests there, and otherwise as a "because" clause in
architecture.md; a commitment into product.md only if it passes its bar and the area's budget; status into the
track's Progress list, or a comment on its item in an outside tracker; an open question into its track's doc, or
an item there; something a user needs into the user's guide, or a page of its own that the guide links, when it needs
depth; something an operator sets up or does into a page of the operator's docs, linked from its guide. Who
performs the action decides the folder. Write it in the doc's shape from docs.md. Then step
10 onwards, in a worktree, unless the user says to do it on the current branch.

## 9. Compose the slice

The repository's `docs/dev/engineering-principles.md`, in the shape docs.md gives under "engineering-principles.md".

1. Which base files apply, from the repository: `principles.md` always; `languages/rust.md` for a `Cargo.toml`;
   `languages/typescript.md` for a `tsconfig.json`; `design/api.md` for HTTP routes; `design/cli.md` for a binary
   with subcommands; `design/ux.md` for a web UI. Within principles.md, leave out a section whose subject the
   project doesn't have: Data without a database, Operations for a library.
2. Copy the sections whole, under the base file's headings, into Shared rules. Record the base commit in the header. The installed plugin is a
   copy without history, so take the commit from the base's repository:
   `git ls-remote https://github.com/bzzzzzz/engineering-kit HEAD`, first seven characters. If the installed copy
   is behind it (a section reads differently from the repository's), say so to the user and copy from a fresh
   clone instead.
3. In a migration, what the old doc said that the base doesn't goes into This project, and each point that
   contradicts a shared rule becomes an override naming the section and the reason. Don't drop a project rule
   because the base is silent on it.

## 10. Check

1. The link check from docs.md, written to the scratchpad directory and run against the worktree root, with the
   docs folder as its second argument when that isn't `docs/`. Zero problems. It also reports a link or a path
   reference into a `work/` folder from code, the README or a permanent doc.
2. `grep -rn` for every deleted or renamed file's name across the repository, excluding `.git` and dependency
   directories. Zero hits.
3. The project's formatters and linters from step 1 that cover what changed: Markdown, code comments, workflows.
4. **Fact check,** when the step rewrote or moved more than about fifty lines that make claims about the code
   (architecture, mechanisms, product behaviour), and not for a status consolidation or a sync. Start a fresh
   general-purpose subagent with `model: "opus"`, read-only, with the worktree path, the docs it wrote or moved,
   and this brief: every claim these docs make about the code must be true of the code in this worktree; read the
   code, not the diff; report each claim that is wrong or that you couldn't verify, with the doc's `path:line`
   and the code that contradicts it; report nothing else. Fix what it finds, or record a real disagreement as
   an open question in the track's doc.

## 11. Pull request

1. Commit on the branch with a clear message. Follow the session's git attribution instructions if there are any.
2. `git fetch origin` and `git merge origin/<default>`, since the default branch may have moved; resolve any
   conflict keeping both sides' intent, and rerun step 10 if the merge brought anything in.
3. `git push -u origin <branch>`, then `gh pr create --draft` to the default branch. The description follows
   docs.md's shape: where things went; what was dropped and where the fact lives instead; what was fixed on the
   way; references repointed; size before and after; checks; notes for review; the next step. For a sync: the
   shared rules that changed, one line each. For a set-up: what each doc was written from. If a writing skill such
   as `write-like-human` is available, follow it.
4. Report to the user: the PR link, the worktree path, what the PR does in three lines, what was fixed on the way,
   anything the fact check found, and the next step. Then stop. When the user chose every step in one session,
   continue when they say the PR is merged; if they ask you to wait for it, poll `gh pr view <n> --json
   state,mergedAt` every few minutes with a Monitor until it's merged, then start the next step from step 4, off
   the latest default branch. After the last step, remove the worktree with ExitWorktree (`remove`) if the user
   asks, otherwise leave it and say where it is.
