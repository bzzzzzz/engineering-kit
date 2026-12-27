# Implementation instructions

What implementation instructions are, their shape and where they live. Read it when writing them. They are a handoff,
not one of the [documents](README.md) an owner reviews: the [rules for the text](README.md#rules-for-the-text) about
sources, examples and reading on its own still bind them.

- **They decide** everything the implementer of one pull request would otherwise have to guess: the behaviour as
  checkable statements, the edge cases, the code to touch, the tests and the checks.
- **They leave out** what the change is for and where its scope ends, which the brief says, and the shape of the
  change, which the [spec](spec.md) says when there is one.
- **Their reader** is an implementer who starts with no context, may run on a cheaper model, and can't ask anything.
- **They take as given** the agreed [brief](brief.md), and the spec, or the design and the work plan, that the change is a part of.

## The shape

Every section stays; a section can be one line. The implementer gets the brief with them, and the spec when there
is one.

**A small change** gets short instructions: Behaviour, Tests, Checks and Decisions, and the other sections only when
they have something to say. In Behaviour, walk only the axes the change touches and don't list the rest. Ask of each
statement as you write it: what requires this, can it be reached, what happens without it.

1. **Scope in the code.** What the brief's scope means here: what must not be touched, and what stays out even where
   it would be easy to add, such as what a design lists as out, not core or open for now.
2. **Behaviour.** What the user sees and can do, as checkable statements.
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
3. **Edge cases.** The ones the walk turned up that need handling, each with
   its chosen behaviour and the path that reaches it. A case nothing can
   reach yet is left out, and so is one where the error already surfaces
   clearly.
4. **Implementation notes.** Files to change; components, hooks, helpers and
   patterns to reuse, by path; what not to create; what becomes dead and must
   be deleted; generated files to regenerate. Each new type, helper, option,
   setting or layer names the requirement it serves. Prefer changing or
   deleting existing code to adding beside it.
5. **Tests.** Each test to add or change, by file, with the scenario it
   proves. Every behaviour this change adds or changes, and that can fail,
   should have one, at the lowest level that proves it. No test for what the
   change leaves alone.
6. **Docs.** Each doc the project keeps current that this change makes
   wrong, by file and section. The piece's box in its track's Progress
   list gets ticked, and so does its work item's box in a work plan when the change completes it, or its entry leaves the tracker's Next; the track's
   last piece dissolves the doc as the project's rules say. In a project
   that tracks its work outside the repository, no file holds status: the
   pull request's link goes on the piece's item as a comment, and a
   follow-up becomes an item there, or a line in the PR description when
   the tracker can't be reached. No file, code comment, test or commit
   message names an item or says something is tracked there: the
   repository has to read without the tracker. Nothing goes
   into the product or decisions doc unless it passes the bar the project
   sets for it: a choice made here usually belongs in a code comment or the
   PR description, and one that does pass is listed under Decisions.
7. **Checks.** Every check the project requires of a change, with its command; the setup a
   fresh worktree needs first (installing dependencies, building a binary the
   tests start); and the order: the narrowest check that covers the current
   edit while iterating, the full set once before handing back.
8. **Decisions.** Every call you made by assumption, with the option chosen
   and why. Mark the ones a product owner might make differently.
   A limit nobody asked for is always one of those: an allow list, a
   narrowed permission, a cap, a timeout, a refusal, a confirmation, a mode
   switched off. The default is to leave it out, ship the open version, and
   write down what to tighten once the feature has been used (a an idea
   for the tracker or the PR). Tuning a limit against real use is cheap;
   guessing it up front costs rounds of loosening. Put a limit in the first
   version only when going without it risks something that can't be undone
   or that reaches someone other than the owner: lost data, a leaked
   secret, another person's access. Then mark it, and it becomes a question
   for the owner.

## Nobody approves them

The brief is agreed, and the spec is shown or approved, as each of them says. The instructions are written from
those. A call in their Decisions that a product owner might make differently, and that neither settled, is asked in
one round, and the answer goes in.

## Where it lives

A file outside the repository, beside the brief, with its path given to the owner, who can read it but isn't asked
to. It isn't kept: once the change is
merged, the code, its tests and the pull request's description say what lasts.
