# Docs

How a repository keeps its docs: the layout, with a folder for each reader, the four rules that keep it from
sprawling, where plans and status are tracked, what
each doc holds and how it starts, how to set the layout up in a new repository, how to migrate an existing one,
how the engineering principles slice is kept in step with this base, and the script that checks the links. Read
it before setting up or restructuring a repository's docs, before writing a doc, and whenever it's unclear where
a fact goes.

## The layout

```
README.md                      thin: what it is, the value, a first result, where the docs are, how to develop.
CLAUDE.md                      the project map, the must-read docs, the doc rules, the git rules.
docs/
  README.md                    the index: the readers, what each doc holds and when to update it.
  user/                        for someone using what the project ships. When it needs a manual.
    README.md                  the guide: from nothing to the value, end to end.
    <aspect>.md                one aspect in depth.
  operator/                    for someone running it, us included. When it runs somewhere.
    README.md                  the guide: from nothing to a running system.
    <aspect>.md                one aspect in depth: configuration, sign-in, mail.
    operations.md              our own production: the setup, deploying, rolling back.
  dev/                         for someone changing the repository. Always.
    product.md                 what the product does and why. Commitments, built or not.
    engineering-principles.md  how we write code here. A slice of this base plus the project's own rules.
    architecture.md            how it's built and why. Mechanisms and reasons, never lists of what the code holds.
    decisions.md               the few choices that are costly to reverse. Append-only.
    ux.md                      how it's meant to be used: the interfaces, the job of each, how they work together.
    work/                      what's in flight. Everything beside it is permanent.
      README.md                the tracker: the tracks in flight, what's next, ideas. Short.
      <track>.md               one track of work: what it is, its progress, its design. Deleted once built.
      <track>-brief.md         the brief the track started from: what, why, the scope, the approach.
      <track>-design.md        the track's design, when it's too long to sit under its progress.
      <track>-architecture.md  the track's technical design: what the system is made of, when it has one.
```

That is the layout of a repository that tracks its work in its own files. One that tracks it elsewhere has no
tracker and no progress in `work/`, only a design per piece of unbuilt work
([Work tracked outside the repository](#work-tracked-outside-the-repository)).

### One folder per reader

1. **`user/` is for someone using what the project ships.** It exists when the product is used through
   something that can't explain itself: a command line, a library, an API, a config file, or a workflow that
   crosses more than one surface.
2. **A web interface is documented for what matters, never for how to click.** No page walks through a screen
   or its buttons: the interface has to explain that itself, and a screen that needs it is a design problem. A
   page is for what a user must understand to use the product well and can't see on the screen, such as how
   the ranking weighs an item, and for a workflow that isn't trivial. A web app whose every workflow is plain
   has no `user/`. How we mean the product to be used is written for us, in ux.md, the promises are in
   product.md, and how each screen behaves is in the code and its tests.
3. **`operator/` is for someone running it, us included.** It exists when the thing runs somewhere: our
   production, a copy others host, or both. A library or a tool that only runs on the user's machine has none.
4. **`dev/` is for someone changing the repository,** and every repository with code has it.
5. **Who performs the action decides the folder.** Making a token on the Account page is the user's;
   resetting a password with a server command is the operator's; regenerating the API types is the developer's.
6. **Three is the cap.** Another kind of reader is a page in one of the three, never a fourth folder.

The index, the four permanent docs in `dev/` and `work/README.md` are the core. `work/` holds what changes as the
work moves, the tracker and a doc per track of work, so the docs beside it are the ones a reader can trust without
checking a date. Links into `work/` run from CLAUDE.md and the index only; a `work/` doc links out to the
permanent docs with `../`, and the link check reports the rest (rule 3 below).

A doc, like a folder, exists only when the project has the thing: an `operations.md` with no production, or a
`ux.md` that only retells the screens, is an empty doc waiting to rot. A mockup, a canvas or a spreadsheet that
lives outside the repository is named once, in the doc that relies on it, as living outside.

### A repository with its own layout

The tree above is the default, for a repository that has no docs layout yet. Where one exists, the location is
the repository's to decide and the content is not.

1. **The location is kept.** A repository that keeps its docs somewhere else, under other folder names, in a
   subdirectory, or where a docs tool wants them, keeps them there. Its CLAUDE.md names the paths, and wherever
   this file or a skill says `docs/dev/`, `docs/user/` or `docs/operator/`, the repository's own path is meant.
   Nobody proposes a move to match this tree. The one exception is a repository on this base's earlier layout,
   `design/` at the root: it moves to `docs/dev/` as a step of a migration
   ([below](#migrating-an-existing-repository)), and until then `design/` is its `dev/`.
2. **The content is owed.** Each reader the project has still gets what this file says they get: the user a guide
   from nothing to the value, the operator a way to run it, the developer the permanent docs. Information that is
   missing is a finding, in a review of code or of docs and whenever docs are written or generated: name what is
   missing and for which reader, and propose adding it in the repository's own layout.
3. **The rules hold wherever the docs are:** one home per fact, status in one place, the bars for product.md and
   decisions.md.

### More than one subproject

A repository that holds several subprojects, each with readers of its own, gives each the same three folders under
its name: `docs/<subproject>/user/`, `docs/<subproject>/operator/`, `docs/<subproject>/dev/`.

1. **The root folders stay beside them,** and are about the product as a whole: what it is for, how the
   subprojects fit, the rules they all follow, such as the engineering principles.
2. **The root may lack files a subproject has,** and the other way round. A doc exists at the level its subject
   lives at: no root `ux.md` when only one subproject has users, no `architecture.md` in a subproject
   whose mechanisms are all shared.
3. **A fact still has one home.** A subproject's doc links up to the root for what is shared and doesn't
   repeat it.
4. **Components of one product are not subprojects.** A server, its web app and its command-line client that
   ship as one product share one set of folders.
5. **Work in flight sits at its level too.** A track about one subproject has its doc in that subproject's
   `dev/work/`; one that crosses subprojects, or is about the product as a whole, has it in the root's. The
   tracker stays one, `docs/dev/work/README.md` at the root, and lists the tracks of every level.

## The four rules

These go in CLAUDE.md, where every session reads them:

1. **One home per fact.** What code or a generated file states, no doc repeats: endpoints are in the API document,
   error codes in the error module, the schema in the migrations, the commands to develop and check in README.md,
   configuration in the operator's or the user's docs. Docs explain mechanisms and reasons, and link to the rest.
   The code is the main documentation and architecture.md a reference: most changes don't touch it, and none adds
   an implementation detail to it.
2. **Status lives in `docs/dev/work/` only,** as state, not history. `work/README.md` is the tracker: the tracks in
   flight with a line each, what's next, and ideas, in about sixty lines at most. Each track's progress is in its
   own doc. Nothing lists what's built: the code and product.md say that, and the pull requests are the history.
3. **A track's doc is temporary.** `docs/dev/work/<track>.md` holds one piece of work while it's built: what it is,
   its progress, its design, its open questions and its ideas. The brief it started from is `<track>-brief.md` beside
   it, and a long design goes in a file of its own, `<track>-design.md`, so the track's doc stays short and is only
   status. Nothing outside `work/` links into any of them but CLAUDE.md and the index: code and the permanent docs
   cite the permanent doc that holds a mechanism, or nothing until one does. Once built, the mechanisms worth keeping
   move into architecture.md or the module docs, what passes rule 4 into product.md and decisions.md, how it's meant
   to be used into ux.md where it passes the bar there, the ideas left over into the tracker, and the files go. Git
   remembers them.
4. **product.md and decisions.md hold the core only.** product.md takes a promise to a user, stated as an outcome,
   that only a product change could break: not how a screen behaves, an edge case or an error state. decisions.md
   takes a choice that had a real alternative someone would propose again, is costly to reverse, and has a reason
   the code can't show: not a name, a label, wording, or anything one pull request can undo. The rest belongs in
   the track's doc, the code and its tests, a code comment, the pull request's description, or, past their own
   bars, ux.md and architecture.md. When in doubt, leave it out, and name every entry added to either doc in the
   pull request's description.

Rules 2 and 3 are written here for a repository that tracks its work in its own files.
[Work tracked outside the repository](#work-tracked-outside-the-repository) says what changes when it doesn't.

What counts as a copy of code, and so has no place in a doc: an endpoint table, a column list, an error-code table,
a second list of the configuration variables, test commands, the numbers in a formula, the contents of a component
in prose, and history such as what a type used to be called. The doc states the mechanism and links to where the
list lives.

## Work tracked outside the repository

A repository may keep its plans, status and ideas in a tracker outside the repository, such as an issue tracker
or a task list: they can change without a commit, and one list can cover several repositories. Rule 2 of its
CLAUDE.md says so, in the tracker's own terms, and `docs/dev/work/` then holds designs only.

1. **A repository tracks its work in one place,** and rule 2 of its CLAUDE.md says which. It is the same on every
   machine: a session never picks for itself. A repository whose CLAUDE.md doesn't say tracks in its own files.
2. **`docs/dev/work/<name>.md` is a design and nothing else:** what the feature or change is and how it works,
   with its brief beside it in `<name>-brief.md`. No Progress list, no Open questions, no Ideas, and no
   `work/README.md`. The design stays in one file however long it is, since no status shares the file with it. A
   spec is the exception: it stays on its task with its pieces
   ([documents/spec.md](documents/spec.md#where-it-lives)). A work plan is on the tracker as well, with its work
   items ([documents/work-plan.md](documents/work-plan.md#where-it-lives)).
3. **Where the tracker can't be reached,** work in such a repository still writes no plan or status into it. A
   follow-up, an idea or an open question is named in the reply and in the pull request's description, so the
   owner can add it.
4. **The repository reads without the tracker.** Not every reader of the code can open it, so nothing committed
   depends on it. No doc, code comment, test or commit message names an item by key, title or link, or says that
   something is tracked there. A design states what it leaves out and what comes later in its own
   words, and stops there: "Out: tag colours", never "Out: tag colours (#123)". The pointer goes one way, from
   the item to the doc and the pull request. CLAUDE.md and the index say where plans live, once each, and a pull
   request's description may name the items it serves.
5. **With a person in the session, new items wait for their yes.** The tracker is the owner's list. A session
   someone is talking to lists the items it would add, one line each, and adds only the ones the owner confirms.
   Agreeing to a design, or answering its open questions, is not that yes. A session nobody is talking to adds
   them without asking, since there is nobody to ask. A comment on an item the session already works on needs no
   yes anywhere.

Wherever the rest of this file says the tracker, a track's Progress list, a Next entry or an Ideas entry, such a
repository has an item in its own tracker in its place, and a track's doc is the design from point 2.

## Conventions

1. **A comment gives the reason in its own words, and cites a doc only when that earns its place.** The
   default is a sentence that says why the code behaves as it does, readable without opening anything. A
   citation is a judgement call. It helps when the reason is a mechanism too long for a comment and shared by
   many places, or a promise a reader must not break without reading it in full. It doesn't when one sentence
   would do, when it stands in for the reason, or when it only says that a doc exists. Every citation is a link
   someone has to keep working.
2. **Stable section names and numbering.** Where code does cite a doc, it cites a section,
   `product.md, Priority §6`, so a section's name and its numbered points are an interface, in the user's and
   the operator's docs as much as in `dev/`. A rename keeps the anchors the code cites, or repoints every
   citation in the same change.
3. **A citation names the file, without the folders:** `architecture.md, Handles`, never
   `docs/dev/architecture.md, Handles`, so moving a folder touches no code. The folder is added only where two
   docs share a name, as the guides do: `user/README.md`.
4. **Each doc opens with what it holds, what it doesn't, and where that lives.** One paragraph. The index says the
   same in one line.
5. **Fix a stale statement; never log that it's stale.** A doc that records that another doc is wrong is two wrong
   docs.
6. **A status doc carries a "Last reviewed" date,** so a reader knows how far to trust it. Other docs don't; git
   has their dates.
7. **Numbered points, a bold lead, one idea each,** so a point can be cited and a change to one shows as one line
   in the diff.
8. **Link, don't restate.** A doc that needs a fact from another links to the section that holds it.
9. **A change updates the docs it makes untrue, in the same pull request.** Changed behaviour that a user's or an
   operator's page describes changes the page with it. A review that finds a reader left without what they need,
   a new command with no place in the guide or a new setting the operator's docs don't name, says so.

## The docs

### README.md

Thin: the first page for every reader, and the home of the developer's commands. In this order:

1. **What it is,** in a sentence or two, and the value: what someone gets from it.
2. **A first result.** The shortest way from nothing to something useful, as commands to copy. One path, the most
   common one.
3. **Where to go next.** A link to each guide the project has: use it (`docs/user/`), run it (`docs/operator/`).
4. **For developers.** How to run it from source, every check with its command, the layout of the repository, a
   link to the index (`docs/README.md`), the licence.

The commands to develop and check live here and nowhere else; CLAUDE.md and the docs point at it. What stays out:
a list of what works or what's built (rule 2), use cases and walkthroughs (the user's guide), configuration and
setting up sign-in, mail or anything else (the operator's docs), a reference of commands or flags (the tool's own
help). A README that grows past about a hundred and fifty lines is holding someone's guide.

A README that ships outside the repository, in a release archive or on a package registry, links to the guides
by full URL, since a relative link is dead there.

### CLAUDE.md

Under two hundred lines, since every session loads it: the project in a paragraph; the components and what each
owns; a pointer to README.md for the commands; the Docs section below; any rules the project has for git. Nothing
that belongs in a doc under `docs/`.

```markdown
## Docs

Read [docs/dev/engineering-principles.md](docs/dev/engineering-principles.md) before writing code. **Must
follow.** Where code and principles disagree, fix one of them.
[docs/dev/architecture.md](docs/dev/architecture.md) explains how it's built and why, and
[docs/dev/decisions.md](docs/dev/decisions.md) records the few choices that are costly to reverse.
[docs/README.md](docs/README.md) indexes every doc and says what each is for:
[docs/user/](docs/user/README.md) for someone using it, [docs/operator/](docs/operator/README.md) for someone
running it, `docs/dev/` for us.

Rules for the docs:

1. **One home per fact.** What code or a generated file states, no doc repeats: endpoints are in `openapi.json`,
   error codes in `src/error.rs`, the schema in the migrations, the commands to develop and check in README.md,
   configuration in `docs/operator/configuration.md`. Docs explain mechanisms and reasons, and link to the rest.
   The code is the main documentation and architecture.md a reference: most changes don't touch it, and none adds
   an implementation detail to it.
2. **Status lives in `docs/dev/work/` only,** as state, not history.
   [docs/dev/work/README.md](docs/dev/work/README.md) is the tracker: the tracks in flight with a line each, what's
   next, and ideas, in about sixty lines at most. Each track's progress is in its own doc. Nothing lists what's
   built: the code and product.md say that, and the pull requests are the history.
3. **A track's doc is temporary.** `docs/dev/work/<track>.md` holds one piece of work while it's built: what it is,
   its progress, its design, its open questions and its ideas. The brief it started from is `<track>-brief.md` beside
   it, and a long design goes in a file of its own, `<track>-design.md`, so the track's doc stays short and is only
   status. Nothing outside `work/` links into any of them but CLAUDE.md and the index: code and the permanent docs
   cite the permanent doc that holds a mechanism, or nothing until one does. Once built, the mechanisms worth keeping
   move into architecture.md or the module docs, what passes rule 4 into product.md and decisions.md, how it's meant
   to be used into ux.md where it passes the bar there, the ideas left over into the tracker, and the files go. Git
   remembers them.
4. **product.md and decisions.md hold the core only.** product.md takes a promise to a user, stated as an outcome,
   that only a product change could break: not how a screen behaves, an edge case or an error state. decisions.md
   takes a choice that had a real alternative someone would propose again, is costly to reverse, and has a reason
   the code can't show: not a name, a label, wording, or anything one pull request can undo. The rest belongs in
   the track's doc, the code and its tests, a code comment, the pull request's description, or, past their own
   bars, ux.md and architecture.md. When in doubt, leave it out, and name every entry added to either doc in the
   pull request's description.

When asked to write a "doc", write it as a Markdown file under `docs/`, in the folder of its reader, or in
`docs/dev/work/` for unbuilt work, and add it to `docs/README.md`, and to the tracker when it's a track, not as an
external document.
```

The four rules go in as they are, with the project's own homes named in rule 1: its API document, its error
module, wherever its schema and configuration live. The opening paragraph names the guides the project has and
leaves out the ones it doesn't. A repository with its own layout names its own paths throughout.

### docs/README.md

```markdown
# Docs

Who each folder is for, what each doc holds, and when to update it. The rules the docs follow are in
[CLAUDE.md](../CLAUDE.md#docs).

| Folder | For | Start at |
| --- | --- | --- |
| [user/](user/README.md) | Someone using <the product> | The guide, which links every page |
| [operator/](operator/README.md) | Someone running it, us included | The guide, which links every page |
| `dev/` | Someone changing this repository | The table below |

| Doc | What it holds | Update it when |
| --- | --- | --- |
| [engineering-principles.md](dev/engineering-principles.md) | How we write code. Must follow | A rule changes, or code and a rule disagree and the rule was the wrong one |
| [product.md](dev/product.md) | What the product does and why. The core commitments, built or not | A promise to a user changes, not when the code catches up with it |
| [architecture.md](dev/architecture.md) | How it's built and why. Mechanisms and reasons, never lists of what the code holds | A mechanism or a reason changes |
| [ux.md](dev/ux.md) | How it's meant to be used: the users we assume, the job of each interface, how they work together | An interface, its job, or an assumption about its users changes, not when a screen does |
| [decisions.md](dev/decisions.md) | The few choices that are costly to reverse: context, decision, what it replaced, consequences | A choice passes its bar, or one is superseded. Append; don't rewrite |
| [work/README.md](dev/work/README.md) | The tracker: the tracks in flight, what's next, ideas | A track starts, ends or changes stage. One line |
| [work/<track>.md](dev/work/<track>.md) | <Track>: what it is, its progress, its design | A piece is done, or the design changes, until it's built |
| [work/<track>-brief.md](dev/work/<track>-brief.md) | <Track>'s brief: what, why, the scope, the approach | Only with the owner's yes, until it's built |
| [work/<track>-design.md](dev/work/<track>-design.md) | <Track>'s design, when it has a file of its own | The design changes, until it's built |

<Anything that lives outside the repository, named once.>
```

One index for the whole of `docs/`. The first table has a row per folder the project has; a guide is its
folder's index, so the user's and the operator's pages have no rows here. The second has one row per doc in
`dev/`: principles, product, architecture, ux when it exists, decisions, then the tracker and the docs in
`work/`. With subprojects, the first table gets a row per subproject's folder, and the second a group of rows
for each `dev/`.

### The user's docs

`docs/user/`, when the product needs a manual ([One folder per reader](#one-folder-per-reader)).

1. **The guide, `user/README.md`, connects the value end to end.** It follows the golden path of the product's
   design ([design/product.md](design/product.md)): from nothing to the value, in the order a new user meets
   it, with the commands to copy. It says why at each step in a line, goes into no depth, and links every other
   page where the path touches it.
2. **A page per aspect that needs depth,** not a page per feature: signing in on a machine without a browser,
   working with agents, the config file. An aspect earns a page when the guide's line about it leaves a reader
   stuck.
3. **A workflow that isn't trivial gets a page,** in a web interface too: one with several steps whose order
   or reason the screens don't show, or one that crosses surfaces, since no single surface can explain steps
   that run through a command line, a settings screen and another tool. The page says what to do and why, by
   the names on the screen, and leaves out where to click.
4. **Reference stays where it is generated.** The tool's `--help` and its built-in guide list the commands and
   flags; the API document lists the endpoints. The docs link there and show the few commands a path needs.
5. **Reference that nothing generates lives in a page,** once: the fields of a config file, the exit codes. Code
   that relies on it may cite the page by section.
6. **No list of features, and nothing about what's coming.** The guide shows what the product does by doing it.

### The operator's docs

`docs/operator/`, when the thing runs somewhere, whoever runs it.

1. **The guide, `operator/README.md`, goes from nothing to a running system:** what it needs, how to start it,
   how to check it's up, and what to set up next, each a link to its page.
2. **A page per thing an operator sets up or does:** configuration, sign-in through a provider, mail, accounts
   and the commands that manage them, upgrades, backups. Each page says what the operator gets, the steps, how
   to check it worked, and what goes wrong.
3. **Configuration has its home here,** in `configuration.md`: every variable with its default and its meaning,
   stated once. The code that reads a variable is the source; the page is where an operator learns it exists.
4. **`operations.md` is our own production,** when there is one: the setup, how a deploy happens, the one-time
   setup, releasing, rolling back, cautions. Dated, since it describes a live system. In a project only we run,
   it may be the whole folder beside the guide; where others host it too, it sits beside the pages for everyone,
   links to them for what they share, and reads to an outside operator as a worked example. Why this hosting
   over another is a decision and lives in decisions.md.
5. **No secrets,** and nothing that only works with our accounts unless the page is `operations.md`.

### product.md

What the product does and why: the core commitments it makes, whether or not the code has caught up with them. A
pitch, then one section per area of the product, each a numbered list of checkable statements, and the roles and
permissions as a table. The section names and numbers are cited from the track docs, and from code where a citation
earns its place, so they stay stable.

It is the core of the requirements, and it stays small enough to read in one sitting.

1. **The bar.** A commitment is a promise to a user, stated as an outcome, that only a product change could break.
   "A link works for one week and can be revoked" is one. What a page shows, what happens to someone who is already
   a member, and what an error says are behaviour: they stay in the track's doc while the work is built, and live
   in the code and its tests afterwards. An expectation stated as an outcome with its number ("the
   board opens in under a second on a phone") is a commitment in its area; how it's measured stays in the design.
2. **The budget.** An area holds about five to eight points. One that needs more is two areas, or it holds
   behaviour. Past the budget, a point is added by merging or cutting, not by appending.
3. **From a design,** only the commitments marked as core move here
   ([documents/design.md](documents/design.md#where-it-lives)).
4. **Not here.** A nice-to-have goes in the tracker's Ideas. A hedge ("probably", "to be
   decided") is a decision not yet made: make it, or keep the question in the track's doc.

### engineering-principles.md

The one doc that is a copy by design: a slice of this base, so that everyone working in the repository reads the
same rules whether or not they have the base. Two parts:

```markdown
# Engineering principles

How we write code here. **Must follow.** Where code and a principle disagree, fix one of them; don't leave them
disagreeing. The shared rules are taken from the maintainer's engineering knowledge base (`engineering/` in
`<the base's repository>`, commit `<sha>`); the sections that don't apply here are left out. This project's own
rules, and the shared rules it overrides, are in the second part.

## Shared rules

### General
<copied from principles.md, section by section>

### Rust
<copied from languages/rust.md>

## This project

### <Area>
1. <A rule only this project has.>
2. **Overrides Shared rules, Data §4.** <The rule here, and why.>
```

Copy sections whole, under the base file's headings, and leave out the sections that don't apply, such as Async in
a project with no async code, and nothing finer: a point that doesn't apply is an override that says so. Keep the
examples generic, or swap them for the project's own. The project part holds what only this project has, such as
its layering and its domain rules, and every override, each naming the shared section and the reason, so a sync
can keep them.

### architecture.md

How it's built and why: principles, the stack with reasons, the layers and how dependencies point, the data model's
conventions, each mechanism a reader couldn't infer from the code (how time is handled, how order stays stable,
how locking avoids deadlocks, how authentication works), deployment, the testing strategy. It opens by naming where
the enumerations live:

```markdown
This doc explains mechanisms and reasons. What the code states, it doesn't repeat: the endpoints are in
`openapi.json`, the error codes in `src/error.rs`, the schema in `migrations/`, the configuration in
[configuration.md](../operator/configuration.md), and the layout in [README.md](../../README.md).
```

1. **The bar.** The code is the main documentation; architecture.md is the reference beside it, for what a
   reader of the code would miss: how the parts fit, and a rule the code relies on but can't show. Most changes
   don't touch it. It changes when a mechanism or its reason changes, never because a type, field, function,
   file, flag or check was added or renamed: the code and its doc comments say those, and a copy here only goes
   stale.
2. **The test for a sentence.** Would a reader of the code miss it? If not, it stays out, or goes in a doc comment
   next to the code it explains.

A section is a mechanism and its reason, under a name code can cite. When a design doc dissolves, its mechanisms
land here as sections. The code that implements one says its reason in a comment, and cites the section where the
mechanism is too long for a comment or shared by many places (Conventions, point 1); while the work was in
`work/`, it cited nothing.

### decisions.md

```markdown
# Decisions

Choices that could have gone another way, with the reasons, so they aren't reopened by accident or without the
context. [architecture.md](architecture.md) describes the mechanisms these choices led to.

One entry per decision, appended at the end, each with the **context**, the **decision**, what it was chosen
**instead of**, and the **consequences**. An entry isn't rewritten once made; when a later decision replaces it,
both say so.

## 1. <The decision, as a sentence>

**Context.** <What was true and what was needed.>

**Decision.** <What was chosen.>

**Instead of.** <The alternatives, and why not.>

**Consequences.** <What follows, good and bad, and what would reopen it.>
```

Numbered, so an entry can be cited as "decision 12". Ten to twenty-five lines each.

Most choices don't get an entry. One does when all three hold:

1. **A real alternative.** Someone who knows the project would plausibly propose it again.
2. **Costly to reverse.** It shapes stored data, a public interface or several components.
3. **A reason the code can't show.** Reading the code and architecture.md wouldn't tell why.

A name, a label, wording, a default, and anything one pull request can undo fail the second. A choice that fails
gets a "because" clause where architecture.md describes the mechanism, a code comment, or a line in the pull
request's description, and no entry. Whoever adds an entry judges it against the bar first and names it in the pull
request's description, so the owner can strike it.

A project of a few years holds twenty to thirty entries. Past that, read the file against the bar and remove the
entries that fail it before adding another. A removed entry's number isn't reused.

### work/README.md

The tracker, in a repository that tracks its work in its own files. It points at the work and holds none of it.
A repository that tracks its work elsewhere has no such file
([Work tracked outside the repository](#work-tracked-outside-the-repository)).

```markdown
# Work

What's in flight, what's next, and ideas. Last reviewed <date>.

## Tracks

In flight. Each has a doc with its own progress.

- [<Track>](<track>.md): <what it is, in a few words>. <Where it stands, in a few words.>

## Next

Defined well enough to start, in rough order.

- **<Step>.** <One or two sentences, with the product.md section it serves.>

## Ideas

Not commitments. product.md holds the commitments.

- **<Idea>.** <One sentence.>
```

About sixty lines at most, an entry a line or two. It has no table of what's built: built is the default, the code
and product.md say what the product does, and a commitment the code hasn't caught up with is a track or a Next
entry. A Next entry becomes a track, with a doc, when it needs a design or more than one pull request; a single
pull request is built straight from its entry, which then goes. An open question belongs to the track it would
change; one with no track is an Ideas entry, or isn't worth keeping. When the file outgrows its size, the oldest
ideas go first.

### work/<track>.md

One track of work: a feature, a restructuring, anything that takes a design or several pull requests. It lives in
`docs/dev/work/` beside the tracker and links to the permanent docs with `../`. In a repository that tracks its
work elsewhere it holds the first paragraph and the design only
([Work tracked outside the repository](#work-tracked-outside-the-repository)): the pieces, the open questions and
the ideas are items there, and the doc names none of them.

```markdown
# <Track>

<What it is and why, in a few lines, with the product.md sections it serves.>

## Progress

- [x] 1. <Piece, one pull request.> <What done means.>
- [ ] 2. <Piece.>

<What comes after these pieces, a line or two.>

## Design

<The design itself, what the rest of the system needs to change, testing. A design or a spec written by
the base's documents/ keeps its own sections in place of this one.>

## Open questions

## Ideas

<What this work turned up and left out. Not commitments.>
```

Progress is the track's status: each pull request ticks its piece in the same change, and the tracker's line
changes only when the track starts, ends or moves to another stage. Only the index and the tracker link to the doc;
the code that builds it cites nothing until its mechanisms are in a permanent doc. When the last piece is built,
the doc dissolves by the third rule, in that pull request: mechanisms to architecture.md or the module docs, what
passes the fourth rule to product.md and decisions.md, what passes ux.md's bar to ux.md, the ideas worth keeping to
the tracker, and the file is deleted with its index row and its tracker line.

**The brief is a file of its own,** `work/<track>-brief.md`, when the track started from one
([documents/brief.md](documents/brief.md)): the track's first paragraph links to it and doesn't retell it. It has a
row in the index, changes only with the owner's yes, and is deleted with the track's doc. A track whose brief is
still being agreed has only that file, and its tracker line says so.

**A track with a work plan** has the plan's sections in place of Progress, in the shape of
[documents/work-plan.md](documents/work-plan.md): Path, Stages with a box for each work item of the stage in hand,
What has to exist and Coverage. It is written once the track's design is agreed, so a track that is designed and
not planned yet has no status section at all. The change that completes a work item ticks its box, and the
tracker's line names the stage.

**A technical design is a file of its own,** `work/<track>-architecture.md`, in the shape of
[documents/technical-design.md](documents/technical-design.md), when the track has one: the components, the
contracts, the technologies and the migration. It has a row in the index, the work plan points at it, and it
dissolves with the track's doc: what is true of the built system goes to architecture.md.

**A long design gets its own file.** The track's doc is opened for one thing most of the time: which piece is
next. Once the design under it runs past about three hundred lines, as one made with the method in
[design/product.md](design/product.md) does, it moves to `work/<track>-design.md`: the design's sections as they
are, with its Parked list and its Ideas. The track's doc keeps what it is, Progress or the work plan, and Open questions, and its
Design section becomes one line linking to the design. The tracker links to the track's doc only, the index has a
row for each file, and both are deleted together. A short design stays in the one file.

### ux.md

How people are meant to use the product, and why it is shaped that way: what a reader of the code can't work out
from the screens, commands and endpoints it defines. An interface here is anything someone interacts with: a web
app, a command line, an API, a library's public surface, a config file, a notification, an agent's tools. It holds:

1. **Who uses it and what we assume about them:** each kind of user, what they come to do, how often, where and on
   what, and what they know already. These are the expectations the design works from, so a change that breaks one is
   noticed.
2. **The interfaces and the job of each:** who it is for, what it is the main way to do, what it leaves to another
   on purpose, and what its users can count on from it, such as "the command line is for scripts, so it never
   prompts". A promise product.md makes is linked, not repeated.
3. **The intended use:** the few core flows, as what the user is after and the order we expect, with the reason
   where another order was possible. Not the clicks, and not the guide, which teaches a user the same path.
4. **Across interfaces:** where a flow starts in one and goes on in another, what carries over and what doesn't,
   what has to mean the same everywhere (names, states, order, permissions), what differs on purpose and why, and
   which one wins when two change the same thing. The mechanism that makes it hold is architecture.md's.
5. **The principles that settle questions** in this product, each with its reason, where they go beyond or depart
   from the shared rules for its kind of surface.

**The bar.** Would someone who read all the code still not know it, and design the next interface or flow wrongly
without it? Otherwise it stays out: a screen's layout, contents or states, a list of commands, the component
toolkit, breakpoints, colours, shortcuts. The code and its tests say those, and while the work is being built the
track's doc does.

A project has one when it has something that passes the bar, whether or not it has a screen: usually once there is
more than one interface or kind of user. The files in `design/` of this base ([ux.md](design/ux.md),
[cli.md](design/cli.md), [api.md](design/api.md)) say how to design each kind of surface; the project's ux.md says
what its surfaces are for and how they work together.

## Setting up a new repository

1. Read what's there: the README, any docs, the code's layout, how it's checked.
2. Write CLAUDE.md with the project map and the Docs section above. Rule 1 names the project's own homes.
3. Write `docs/README.md`, then the core docs in `dev/` from what the code and the README already say: product.md
   from the product as it is and as it's meant to be; engineering-principles.md as a slice (above) from the
   sections of this base that apply; architecture.md from the mechanisms the code can't explain on its own;
   decisions.md with the few choices visible in the code that pass its bar; `work/README.md` with what's in flight
   and what's next.
4. Write the guides for the readers the project has ([One folder per reader](#one-folder-per-reader)): the
   user's when it needs a manual, the operator's when it runs somewhere, each with the pages its guide links.
   What the README held for them moves there.
5. Trim the README to its shape, and point it at the guides and the index.
6. Run the link check (below) and the project's own checks. One pull request.

## Migrating an existing repository

A repository whose docs grew without the rules mixes four kinds of writing, product intent, engineering rules,
architecture and specs, and status leaks into all of them. Its README often holds the user's and the
operator's docs as well. Audit first, with no changes; then one pull request per step.

**The audit.** For every doc: lines, how many commits touched it (`git log --oneline -- <doc> | wc -l`), and what
kinds of writing it mixes. Then across the docs: in how many places status is tracked; which passages are prose
copies of code or generated files, each checked against the code; stale statements, each verified against the code;
references to things the repository can't resolve; how many code comments cite docs, by file
(`grep -rn '<doc>.md' src/`), since each is a citation to keep working, and how many of them name a folder; and
what is worth keeping as it is. A doc touched in most commits is the cost signal. Then by reader: which readers
the project has; what the README and the docs hold for each, in lines; and what each is missing, a guide from
nothing to the value for the user, a way to run it for the operator, a setting or a command no page names.

**The proposal.** The audit's findings; the target layout as a tree; a table of today's docs and where each goes;
the steps in order, lowest risk and biggest churn reduction first: status and the rules, then architecture and
decisions from the technical design, then dissolving built specs, then
merging docs of one kind, then the README thinned to its shape, with what it held for users and operators moved
into their guides and what each reader was missing written, then product last, cut to its bar, with ux.md and
decisions.md read against theirs; and the calls only the owner can make: merge or keep, delete or archive, what lives
outside the repository. The target layout is in the repository's own location
([A repository with its own layout](#a-repository-with-its-own-layout)). A repository on the earlier layout gets
one more step, on its own and mechanical: `design/` moves to `docs/dev/`, its index to `docs/README.md`, every
link and path follows, and each citation in code that names the folder becomes the bare file name, so no later
move touches code. Ask the owner's calls in one go, with the granularity of the work: one pull request per session,
or every step in one session with a pause for review between.

**Each step.** A fresh branch off the latest default branch. Move content by the rules; drop the copies of code;
fix stale statements on the way and say so; keep the section names the code cites, or repoint every citation in
docs, code comments and CI workflows; repoint a citation of a doc that moves into `work/` to the permanent doc that
holds the mechanism, or drop it; run the link check and grep for every deleted file's name; run the project's
formatters and linters. The plan is a track: `work/docs-migration.md` holds the steps as its progress, with a line
in the tracker, so a fresh session can pick up the next step. The
pull request description: where things went, what was dropped and where the fact lives instead, what was fixed on
the way, references repointed, size before and after, checks, notes for review, and the next step.

## Syncing the slice

When this base changes, each repository that copied the section gets one pull request:

1. `git log --oneline <slice commit>..HEAD -- engineering/` in this base's repository says what changed. Nothing
   relevant,
   nothing to do.
2. Rewrite the Shared rules part from the current base, the same sections as before, and update the commit in the
   header. Keep the project part as it is.
3. Read every override against the new text: an override whose shared rule now says the same thing is deleted;
   one whose rule moved names the new section.
4. Run the link check. The pull request lists the shared rules that changed, one line each.

## The link check

Every relative link in the docs points at a file that exists, every `#anchor` names a heading of its target, and
nothing outside a `work/` folder links or refers into it but CLAUDE.md and the index. Run it on the repository
root before every docs pull request. It reads `docs/`; a repository that keeps its docs elsewhere passes the
folder as a second argument.

```python
"""Check that every relative Markdown link in the repo's docs points at a file that exists, that a #anchor on a
Markdown target names a heading of that file (GitHub's slug rules, roughly), and that nothing outside a work/
folder links or refers into it, except CLAUDE.md and the index. The second argument is the docs folder, when it
isn't docs/."""
import pathlib
import re
import sys

root = pathlib.Path(sys.argv[1]).resolve()
docs = root / (sys.argv[2] if len(sys.argv) > 2 else "docs")
works = [p for p in docs.rglob("work") if p.is_dir()]
may_link_work = {root / "CLAUDE.md", docs / "README.md"}
skip = {".git", ".claude", "node_modules", "target", "dist"}
files = [root / "README.md", root / "CLAUDE.md", *sorted(docs.rglob("*.md"))]
link = re.compile(r"\]\(([^)#\s]+)?(#[^)]*)?\)")
cites_work = re.compile("|".join(re.escape(w.relative_to(root).as_posix()) + r"/\S+\.md" for w in works) or "(?!)")


def in_work(path):
    return any(w in path.parents for w in works)


def slugs(path):
    out = set()
    for line in path.read_text().split("\n"):
        m = re.match(r"^#{1,6}\s+(.*)$", line)
        if not m:
            continue
        text = re.sub(r"[`*_]", "", m.group(1)).strip().lower()
        text = re.sub(r"[^\w\- ]", "", text).replace(" ", "-")
        out.add(text)
    return out


bad = 0
for f in files:
    for n, line in enumerate(f.read_text().split("\n"), 1):
        for target, anchor in link.findall(line):
            if target.startswith(("http://", "https://", "mailto:")):
                continue
            dest = ((f.parent / target) if target else f).resolve()
            if not dest.exists():
                print(f"{f.relative_to(root)}:{n}: broken link {target}")
                bad += 1
                continue
            if anchor and dest.suffix == ".md" and anchor[1:] not in slugs(dest):
                print(f"{f.relative_to(root)}:{n}: no heading {anchor} in {dest.relative_to(root)}")
                bad += 1
            if in_work(dest) and not in_work(f) and f not in may_link_work:
                print(f"{f.relative_to(root)}:{n}: links into a work/ folder ({target})")
                bad += 1

# Code, workflows, scripts and the README may name a doc's path; none may name a work doc.
for p in root.rglob("*"):
    if not p.is_file() or skip & set(p.relative_to(root).parts) or in_work(p) or p in may_link_work:
        continue
    try:
        text = p.read_text()
    except (UnicodeDecodeError, OSError):
        continue
    for n, line in enumerate(text.split("\n"), 1):
        if cites_work.search(line):
            print(f"{p.relative_to(root)}:{n}: cites a doc in a work/ folder")
            bad += 1
print("problems:", bad)
```

Write it to a scratch directory, not the repository, and run it with `python3 -I check_links.py <repo root>`, or
`python3 -I check_links.py <repo root> design` for a repository on the earlier layout.
