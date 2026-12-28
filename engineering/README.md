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
| [information.md](information.md) | Where information goes and how it is written, for any subject and store: working information, which ends when the work does, and standing information, which says how things are; where each is kept; standing information beside its thing, in a library or in an index; which entry, one home per fact, the shape of a place, what an entry adds, changing one | Writing something down for later; unsure whether or where to write it; adding to a knowledge base, a set of docs or notes |
| [writing.md](writing.md) | Writing a piece of information so its readers get what they came for: purpose and readers first and asking when they can't be told, serving readers who know different amounts, the answer first, the stage, explaining by one method and finding what it needs before writing, what comes last | Writing or rewriting an entry, a document or a page that others will read later |
| [languages/rust.md](languages/rust.md) | Writing Rust: tooling, naming, structure and types, inputs, function bodies, errors, async, logging, layout, tests | Writing or reviewing Rust |
| [languages/typescript.md](languages/typescript.md) | Writing TypeScript and React: strictness, generated types, server state, thin components, the URL as state, accessibility, tests | Writing or reviewing TypeScript |
| [review.md](review.md) | Reviewing code, a design or a plan: the rules, what to look at and in what order, rating by impact and cost to change later, the shape of the feedback and of one finding, answering a review | Reviewing anything; writing a reviewer's brief; answering a review |
| [design/product.md](design/product.md) | Designing a product, a feature area or a new surface: value, golden path, workflows, behaviours, interface by frequency and necessity, and what the system must hold, with the rules for staying at each step's level and for reviewing it | Starting a product; designing anything bigger than one pull request; reviewing a design |
| [design/architecture.md](design/architecture.md) | Designing the architecture, a technical design: the facts first (what exists, how things are built and run here, what the world offers, what the owner prefers), then components, contracts and data, the technology of each component and where the choice comes from, and the migration from what runs today | What the system does is settled and what it is made of is open; choosing a technology for a system; replacing a system |
| [documents/](documents/README.md) | The documents written before code: what a brief, a product design, a technical design, a work plan, a spec and a plan are and which one to write, how the brief each starts from is agreed, the rules for their text, and a file for each, plus the implementation instructions handed to an implementer | Writing, reviewing or choosing a document that comes before the code |
| [workflow.md](workflow.md) | Approaching a task: which path or skill fits what the task asks, what holds before a change goes to review (size and splitting, mockups, checks, follow-up work), how an unattended run stops and goes on | A task arrives and no skill was named for it; handing a change to review; working a task with nobody in the session |
| [discretion.md](discretion.md) | What an agent decides on its own, what it decides and calls out, and what it asks the owner first: sources before assumptions, nothing invented, weighing by consequence and by what it adds, how to ask | Writing a brief, a design, a spec or a plan; whenever work meets something the request didn't settle |
| [effort.md](effort.md) | Judging and stating effort: what is cheap for an agent, finding out who really has to be involved, the sizes S to XL by what the work asks of the owner, of people outside and of agent coordination, what is stated beside a size | Stating an effort or a size; leaving something out as too much work; writing that a step needs another team, a ticket or a wait |
| [planning-work.md](planning-work.md) | Getting from an agreed technical design to the thing built: what the design must say first, what its technologies take for the team that builds it, the path of working states connected from the first stage, stages, and work items defined well enough for someone else to own | A design is agreed and the work is more than one person or session carries; reviewing a work plan |
| [pieces.md](pieces.md) | Cutting a change into pull requests that each ship alone | Planning a change that takes several pull requests |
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
