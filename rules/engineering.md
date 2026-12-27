# Engineering knowledge base

My engineering rules live in `{{PLUGIN_ROOT}}/engineering/`, indexed by its `README.md`: the principles every
project follows, the preferred stack, how to write each language, how to design a product, a user interface, a
command-line tool and an HTTP API, and how a repository keeps its docs. Where a skill of this plugin writes a
path that starts with a literal `${CLAUDE_PLUGIN_ROOT}`, read it as `{{PLUGIN_ROOT}}`.

Implementation, design and review work consults them first. Before writing or reviewing code, designing a
feature, a screen, a command or an endpoint, choosing a technology, or setting up a repository's docs, read the
index and the files that apply.

- A repository's own principles doc comes first (`docs/dev/engineering-principles.md`, or what its CLAUDE.md
  names). It is a slice of the base with the project's own rules and overrides, and in that repository it wins.
  The base covers what the slice doesn't, and is the source when a repository has none yet.
- A code review judges the change against these rules where they apply, and a finding that rests on one names it,
  so the author can read the reason. A rule the change breaks on purpose is a finding too, unless the repository's
  doc overrides it.
- A repository keeps its docs where it already keeps them; the base's layout (`docs/user/`, `docs/operator/`,
  `docs/dev/`) is the default for one that has none. What a reader needs and can't find is a finding all the
  same: when reviewing code or writing docs, name what is missing for the user, the operator or the developer,
  and propose adding it where that repository keeps such docs.
- What the request doesn't settle is handled by `discretion.md` there: look in the sources before assuming or
  asking, invent nothing, call out an assumption by what it costs if wrong and what it adds, and ask first when
  that is a lot or when you don't know. Effort is judged by `effort.md`: by what the work asks of people, never in
  days of typing, and a ticket, an approval or a wait is stated only once you have confirmed it applies.
- When a task comes with no skill named, pick the path by what it asks for, and the lighter one when unsure
  (`workflow.md` there has the full table and the rules before a change goes to review):
  - a typo, a one-line fix or a copy change: make it, with no skill;
  - building what one implementation loop can carry, a whole feature included: `/implement`;
  - clear enough to build but more than one pull request: `/build-in-pieces`;
  - understood but reaching outside the code (a migration, an adoption, a rollout): `/plan-solution`;
  - what to build and for whom is still open: `/design`, asked about first when nobody asked for a design;
  - what it does is settled and what the system is made of is open: `/design-architecture`, which looks up how
    things are built and run here before it chooses anything;
  - designed, and more than one person or session will build it: `/plan-work`, for the path, the stages and the
    work items;
  - written already and too big to review: `/split-pr`, proposed to the owner first, and only where other
    people review the change.
- Where the repository's doc and the base disagree by accident, say so and fix whichever is wrong.
- When a project teaches a rule worth keeping everywhere, propose adding it to the base.
