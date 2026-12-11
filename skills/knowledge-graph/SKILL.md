---
name: knowledge-graph
description: >-
  Use when the user runs /knowledge-graph, or asks to build, create or
  reorganise a knowledge graph or a layered knowledge base over many
  sources: "build a knowledge graph of X in <path>", "turn this folder into
  a layered knowledge base", "index these repos and docs so agents can find
  things", "continue the graph". Applies engineering/knowledge-graph.md in
  stages: collects what exists from the sources the user gives and the
  user's own view of the domain, structures it into trees, layers, relations
  and documents, stops for the owner's review of that structure, then
  creates the graph at the path, fills it with subagents, and validates that
  nothing collected was missed. Not for one repository's own docs
  (/docs-layout).
argument-hint: "<path> [sources and scope] | continue"
user-invocable: true
---

# Knowledge graph

$ARGUMENTS

The method lives in the base: `${CLAUDE_PLUGIN_ROOT}/engineering/knowledge-graph.md` holds what a graph is, its
layout, the root and `GRAPH.md`, the rules, trees and layers, the node index, relations, the graph's own documents
and the glossary. This skill is the procedure. Read that file in full before anything else, every time; don't work
from memory of it.

The work runs in two turns at least. The first collects and structures, and ends at the owner's review. Nothing is
written at the path before the structure is approved. The second creates, fills and validates the graph. A session
that starts with "continue" picks up from the working folder ([step 5](#5-review-with-the-owner)).

## Rules

- **The structure is approved before the graph is written.** Not a first tree "to see how it looks".
- **Facts have sources.** Every thing, alias, relation and fact in the graph comes from something read: a file, a
  doc, a command's output, a page, or the user's word. What couldn't be confirmed is an open question at review,
  never a node or a fact.
- **Don't invent the organisation.** A team, an owner, a relation or a scope border appears only if a source or the
  user says so.
- **Nothing collected is lost silently.** Every source and every thing collected ends up linked, placed, moved into
  a graph document, or dropped with a reason the owner saw at review.
- **Link, don't copy.** The graph holds a fact only when it has nowhere else to live, as the base says. Collecting
  a fact doesn't earn it a place in the graph; knowing where it lives does.
- **Never write to the default branch.** When the path is in a git repository, the graph is written on a branch in
  a fresh worktree and arrives as a draft pull request.
- **Keep internal details inside.** Search internal sources with the tools the session has. On the public web,
  search only for public tools and standards, in general terms.

## 1. Frame it

From the request, write down:

- **The path** where the graph goes, and whether it is empty, holds an existing knowledge base to reorganise, or
  is part of a repository with other content.
- **The domain:** what the graph is about, in a sentence.
- **The scope:** what is in, and what is out but related (the neighbours).
- **The sources:** repositories, folders, docs sites, wikis, trackers, dashboards, live commands, and the existing
  content at the path, if any.

Then ask the user, in one round, for what only they know. Every answer is optional, and what they say shapes the
collection:

- How they see the domain divided: the trees they expect, the big parts, the layers.
- Where the scope ends, and what lies just outside it.
- The questions people most often come with. These become the walks that validate the graph
  ([step 8](#8-validate)).
- Sources not listed yet, and sources known to be stale.

Create the working folder in the session's scratchpad directory, `knowledge-graph-<domain>/`, and write the frame
there as `frame.md`. Everything this skill collects and decides lives in that folder until the graph is written.

## 2. Collect

Read every source, and the existing content at the path, into a **catalog**: one entry per thing found.

**Split the reading across explore subagents** when there are more than a few sources: one per group of related
sources, read-only, in parallel. Give each its sources, the frame, and the catalog format below, and ask it to
return entries only, with no structure proposed. Read the small sources yourself.

Each entry, as a row in `catalog.md`:

| Field | What it holds |
| --- | --- |
| Thing | Its name as the sources use it |
| Kind | System, component, codebase, team, concept, outside party, effort, document; whatever the sources show |
| Aliases | Other names, old names, ids, repository and service names, alert names |
| Contained in | What it is part of, by the evidence |
| Relations | Other things it owns, depends on, serves, changes; each with the evidence |
| Sources | Each place its information lives, with a line on what is there |
| Homeless content | What the sources say about it that has no home outside the place being reorganised |
| Evidence | Where the entry came from |

Also list, in `sources.md`, **every source read**, each with what it holds and its state: current, stale, partly
stale, history only. For an existing knowledge base being reorganised, list every file in it.

Merge the subagents' entries yourself: the same thing under two names becomes one entry with both as aliases.
Note where sources contradict each other, and where the user's view from step 1 and the evidence disagree.

## 3. Structure

Work out the graph's shape from the catalog and the user's view, by the base's rules:

1. **The pillar,** and its layers, each defined in a line. The kinds in the catalog that follow material reality
   decide it.
2. **The other trees,** only those the catalog and the user's questions need, each with its layers and its
   coverage: complete for its kind, or selective.
3. **Placement:** every catalog entry becomes a node in one tree, an alias of another node, a source of a node, or
   content of a graph document. A thing whose place isn't clear goes under `Unplaced` and becomes a question.
4. **Relations:** the named relations the graph uses, each with its inverse, and every relation from the catalog
   placed on the highest node it fully applies to.
5. **The graph's own documents:** each piece of homeless content either becomes a document beside the node it is
   about, or is dropped as history the present doesn't need.
6. **Parts in other repositories,** if a branch already lives elsewhere and stays there.
7. **The existing content,** for a reorganisation: what each file becomes, link, graph document, or deletion, and
   why.

Check it by walking the user's questions from step 1 through the outline on paper. A question with no clear path is
a missing alias, relation, layer or tree.

## 4. Write the proposal

In the working folder:

- **`GRAPH.md`,** the draft, in the shape the base gives: the trees, layers, coverage, pillar, relations, document
  kinds, source tags (one per kind of source the catalogs hold), parts in other repositories. The rules section
  is left for step 6.
- **`README.md`,** the draft root: the domain, the scope borders, the trees.
- **`outline.md`:** every node, tree by tree, as an indented list with its one-line definition, its aliases, its
  relations, and the catalog entries and sources it takes. Then the graph's own documents, each with what goes into
  it. Then the existing files and what becomes of each.
- **`questions.md`:** what needs the owner. Things in `Unplaced`; contradictions between sources; places where the
  user's view and the evidence disagree, with both; content proposed for dropping; scope borders the sources leave
  unclear.

## 5. Review with the owner

Give the owner, in the reply:

- The trees, each with its layers and coverage, in a line or two.
- The top two layers of each tree, so the shape can be judged at a glance.
- Counts: things collected, nodes, aliases, relations, graph documents, things dropped.
- The questions, in one round, with the option the proposal assumes first.
- The working folder's path, for the full outline.

Then stop. When the owner answers, change the proposal and show what changed, until they approve it. A session that
starts with "continue" reads the working folder, checks with the owner that the proposal is the approved one, and
goes on to step 6.

## 6. Create the graph

1. When the path is in a git repository: `git fetch origin`, then a fresh worktree on a new branch from the tip of
   the default branch. From here, every path is the worktree's.
2. Write the root `README.md` and `GRAPH.md` from the approved drafts. Copy the base's Rules section into
   `GRAPH.md`, with the base's commit: `git ls-remote https://github.com/bzzzzzz/engineering-kit HEAD`, first seven
   characters.
3. Create every node of the outline as a directory with a skeleton index: title, definition, aliases, `Up` line,
   and the `Children` table. Do it yourself, in one pass, so the skeleton matches the outline exactly before
   anyone fills it.

## 7. Fill it

**Fill each branch with a general-purpose subagent,** in parallel, one per top-level branch of a tree, or per
group of small branches. Their directories don't overlap, so they don't collide. Each gets a brief that stands on
its own:

- the paths of the base's `knowledge-graph.md`, the graph's `GRAPH.md`, and its branch;
- its part of the outline and the catalog entries and sources it takes;
- the relations on its nodes, exactly as the outline places them, so both ends of each relation are written by
  whoever owns that node and match;
- the graph documents in its branch, with the content each takes;
- the rules: write only inside its branch; link, don't copy; every link with a description; a fact it can't source
  is left out and reported; no node, relation or alias the outline doesn't have;
- the report: each node written, each source linked, each catalog entry used, and anything it couldn't place or
  confirm.

Write the root's documents and the glossary yourself after the branches come back: the glossary from every node's
title and aliases and every `Documents` row.

For a reorganisation, remove each existing file only once everything the outline takes from it is in the graph,
and every link to it is repointed.

## 8. Validate

1. **Nothing missed.** Every catalog entry and every source in `sources.md` is in the graph as a node, an alias, a
   source row or document content, or was dropped at review. List what isn't, and place it.
2. **The shape holds.** Every directory has a `README.md`; every node is reachable from the root through the trees,
   `Children` and `Documents`; every `Up` line is returned by its parent's `Children`; every relation is on both
   ends; every relative link resolves; links across repositories are full URLs. A short script in the scratchpad
   directory does this.
3. **The walks work.** Start a fresh explore subagent with the graph's path, the user's questions from step 1 and a
   few made from the catalog, and this brief: answer each by walking the graph from the root or the glossary,
   reading only indexes and documents, without searching; for each, report the path taken, where it had to guess
   or backtrack, and whether it reached the right source. Fix each failure with an alias, a relation, a better
   description, a layer or a tree.

Fix what each check finds, and run it again until it is clean.

## 9. Hand it over

When the path is in a git repository, commit on the branch, push, and open a draft pull request to the default
branch, with a description in the repository's template: the trees, the counts, what was dropped and why, what
was moved out of the old content, the validation results, and what is still in `Unplaced`. Otherwise, report the
same in the reply.

Report to the user: the pull request's link or the path, the trees in a line each, what is still open, and the
working folder's path. Then stop.
