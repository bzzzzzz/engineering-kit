# Engineering knowledge base

How I build software, in one place: the rules every project follows, the technologies I reach for and why, how to
write each language, how to design a product, a user interface, a command-line tool and an HTTP API, and how a
repository keeps its docs. Repositories copy the parts that apply; this is where a rule is decided and changed.

## Files

| File | What it holds | Read it when |
| --- | --- | --- |
| [principles.md](principles.md) | The rules every project follows: simplicity, parts and flow, boundaries, data, errors, security, testing, operations, dependencies, changes | Starting any implementation or design work; writing or reviewing a repository's engineering principles |
| [stack.md](stack.md) | The preferred technology for each need, with the reason and when not to use it | Starting a project, choosing a library, reviewing a new dependency |
| [docs.md](docs.md) | How a repository keeps its docs: the layout with a folder per reader (user, operator, dev), a repository's own layout and subprojects, the four rules, work tracked outside the repository, a thin README, each doc's shape and template, setting it up, migrating an existing repository, syncing the principles slice, the link check | Setting up or restructuring a repository's docs; writing or updating a doc for a user, an operator or a developer; deciding where a fact goes; reviewing whether a change leaves a reader without what they need |
| [knowledge-graph.md](knowledge-graph.md) | How to lay out a knowledge base spanning many sources: the layout and how to walk it, the root and GRAPH.md, the rules, trees and layers, the pillar, coverage, parts in other repositories, a node's index, relations, common trees, the graph's own documents and history, the glossary | Building or reorganising a knowledge base across repositories; adding a node to one |
| [languages/rust.md](languages/rust.md) | Writing Rust: tooling, naming, structure and types, inputs, function bodies, errors, async, logging, layout, tests | Writing or reviewing Rust |
| [languages/typescript.md](languages/typescript.md) | Writing TypeScript and React: strictness, generated types, server state, thin components, the URL as state, accessibility, tests | Writing or reviewing TypeScript |
| [review.md](review.md) | Reviewing code, a design or a plan: the rules, what to look at and in what order, rating by impact and cost to change later, the shape of the feedback and of one finding, answering a review | Reviewing anything; writing a reviewer's brief; answering a review |
| [design/product.md](design/product.md) | Designing a product, a feature area or a new surface: value, golden path, workflows, behaviours, interface by frequency and necessity, parts and contracts, stages, with the rules for staying at each step's level and for reviewing it | Starting a product; designing anything bigger than one pull request; reviewing a design |
| [design/write-up.md](design/write-up.md) | The design as one read: the doc's shape for a reader who wasn't there, what each step's section becomes, and the rules for its text | Drafting a design in one pass; finalizing a step-by-step design; reviewing whether a design reads on its own |
| [design/ux.md](design/ux.md) | Designing a user interface: principles, one app at every width, overlays, confirmations, touch, theme, keyboard, errors, the walk before a screen ships | Designing or changing a screen or a flow |
| [design/cli.md](design/cli.md) | Designing a command-line tool: command shape, naming things, output, errors and exit codes, configuration, signing in, layout, tests | Designing or changing a command-line tool |
| [design/api.md](design/api.md) | Designing an HTTP API: the contract, errors, paths and handles, writes and concurrency, responses, lists, time, authentication | Designing or changing an endpoint |

## How a repository uses it

1. **The repository's principles doc is a slice of this base.** `docs/dev/engineering-principles.md` has two parts:
   **Shared rules**, copied from here section by section, leaving out the sections that don't apply, and **This
   project**, the rules only that project has and the shared rules it overrides, each override naming the shared
   section it replaces and the reason. Its header names the commit of this base it was taken from. The shape is in
   [docs.md](docs.md#engineering-principlesmd). Anyone working in the repository, with or without this base, reads
   the same rules.
2. **In a repository, the slice wins.** Work there follows the repository's doc. This base fills what the slice
   doesn't cover: a subject the project meets for the first time, such as its first CLI, a repository that has no
   slice yet, or a new project. Where the slice and the base disagree by accident, fix whichever is wrong; where the
   base turns out wrong for every project, fix the base.
3. **Changes here reach a repository through a sync.** `git log <commit>..HEAD -- engineering/` in this repository
   says what changed since the slice was taken; the shared part is rewritten, the project part kept, and the result
   goes in as one pull request ([docs.md](docs.md#syncing-the-slice)).

## Rules for this base

1. **One home per fact.** A rule lives in one file; the others link to it. The language files hold what is true of
   the language, the design files what is true of the kind of surface, principles.md what is true everywhere.
2. **Each file opens with what it holds and when to read it,** and the table above says the same, so a reader finds
   a rule in one step.
3. **Generic.** No project names. Examples are made up or neutral, and a rule that came from one project is written
   as it applies to the next.
4. **Must or prefer.** A rule says which it is. A preference names the alternative and when it would be the better
   choice.
5. **Change it when a project teaches something:** a review finding worth keeping, a rule that didn't survive
   contact with a second project, a technology that disappointed. Edit in place; git remembers the old text. Then
   sync the repositories that copied the section.
