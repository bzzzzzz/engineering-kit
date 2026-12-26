# Implementation spec

How one pull request is built, for an implementer who starts with no context. Read it when writing or reviewing one.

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
