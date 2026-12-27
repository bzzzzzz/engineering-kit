# Review

How to review anything handed over for a second look, such as a code change, a design or a plan. It covers what to
look at, how to rate what you find, and how to give the feedback. Read it when you review something, write a brief
for a reviewer, or answer a review. The rules a review judges against are in the other files of this base. This
file says how to apply them to someone else's work.

## Rules

1. **Judge against the written rules.** Use the repository's principles doc first, and the files of this base that
   apply where it says nothing. A finding that rests on a rule names that rule, so the author can read the reason.
   A rule the subject breaks on purpose is still a finding, unless the repository's doc overrides it.
2. **Stay at the subject's level.** A code change is judged on whether it's correct, its own design, its tests and
   how it fits the code around it. Don't redesign the system around it. Raise a concern about the wider system only
   when the change has a serious consequence there, such as a stored format, a public contract, a security boundary
   or a cost that grows with use. Raise it once, in the change's own terms. A design or a plan is judged on its
   parts, contracts, data, failure modes, order and cost. Go into implementation only when a detail decides whether
   the design can work at all. A thought from below the level that changes nothing at this level gets one Parked
   line if it's worth remembering, and is dropped if it isn't.
3. **Read in context, never from the diff alone.** For code, read the callers, the wiring, the tests, the
   migrations and the config. For a design, read the docs it builds on and takes as given.
4. **Verify each finding before you report it.** Cite `path:line`, or quote the statement you're challenging. When
   you couldn't confirm a finding, say how confident you are.
5. **A finding that asks for more names what reaches it.** More means a guard, a case, a check, a test or a limit.
   Name the real caller, data or actor that would hit the scenario. If nothing reaches it today, it isn't a finding
   ([principles.md](principles.md#general), "Build for the cases that happen").
6. **A finding that asks for a restriction names the harm.** Say who the harm reaches. "It could be misused" isn't a
   finding when the only person who could misuse it is the owner, running their own tool. A limit the subject adds
   that nobody asked for is a finding in its own right ([principles.md](principles.md#general), "Open first,
   restrict on evidence").
7. **Look as hard for what should come out as for what is missing.** For example: a guard for a state that the types
   or an earlier check already rule out, a fallback that hides a failure, an option nothing sets, an abstraction with
   one use, a compatibility path for data or callers that don't exist, or a test of something the change doesn't
   touch. Ask whether a smaller change would do the same job.
8. **Review with fresh eyes when the author's framing could steer you.** A reviewer who saw how the subject came about
   inherits the author's view. Give the reviewer the subject and the docs it builds on, not the conversation that
   produced it.
9. **Report only what is worth the reader's time.** The reviewer has little focus time to spend, and every
   finding costs the author attention to read, weigh and answer; a list full of small things annoys them and hides
   the ones that matter. Don't report a finding that:
   - changes nothing at the subject's level of abstraction;
   - is a small edge case, isolated, that a real user is unlikely to hit and that does no lasting harm when they do;
   - is a problem only in theory, with no real caller, data or actor that reaches it (rule 5);
   - is a style preference the project's linters and conventions don't ask for.

   When in doubt, leave it out. "Nothing worth changing" is a valid report; a short list is a good one.

## What to look at

### The design of the solution

A code change makes design decisions as much as a design doc does, so these checks apply to both. Take them at the
subject's level: a code change is judged on its own design, not on the system around it (rule 2), and a design on
the level it decides. Roughly in order of how much they matter:

1. **The problem.** Is the problem real? Is all of it solved, or at least as much as the subject claims? For code,
   look for other paths, entry points, configurations or versions where it still happens; for a design, for actors
   and use cases it leaves out. Does it fix the root cause, or only hide the symptom with a retry, a catch-all, a
   special case or a pinned version? A symptom fix can be fine as a stopgap, but say that it is one.
2. **Problem first or solution first.** Check whether the solution was worked out from the problem or from a
   solution someone already had in mind. One that started from a solution covers what that solution handles and
   misses the rest of the problem. Signs of it: the problem is stated as the solution ("we need a queue") instead of
   what goes wrong and for whom; the goals and the cases are ones the chosen mechanism serves well; no other
   approach is named, or the others are set up to lose; the mechanism is detailed before the problem is settled.
   When you see it, restate the problem without the solution, list what it needs that the subject doesn't cover,
   and report each one as a gap.
3. **The right place and direction.** Is the problem solved where it arises, at the layer that owns it? Watch for a
   fix in the consumers when the producer is the one that's wrong, or a tool around a process that should change.
   Name what this is an instance of, and the existing form, standard or product worth borrowing from. When the
   right place is a component someone else owns, name it, and weigh fixing it there against the workaround living
   here. Check the direction too: a part that reaches for an input nobody passed it, calls back to its driver to
   ask how to behave, or invokes a sibling breaks [Parts and flow](principles.md#parts-and-flow).
4. **Interfaces and contracts.** In code: a new public API, a type or function other modules or packages call, a
   plugin or hook mechanism, a configuration format, or an extension point others will build on. In a design: the
   contracts between its parts and with the systems around it. Once others build on one, it is hard to change, so
   it gets a closer look than what sits behind it:
   - **The right level and the right abstraction.** Does it sit at the layer that owns the concept, or does it
     expose one caller's need, or the current implementation, as the general contract? Does it name the concept
     the callers think in? Would a plausible next use fit by adding to it, rather than by changing its shape? That
     is a test of the shape, not a reason to build for that use now ([principles.md](principles.md#general),
     "Simple first").
   - **Long-term maintenance.** Ask what it costs the people who keep it alive: how many concepts, modes and
     options a reader must hold to use it or change it, and whether they interact. Ask what it costs to evolve:
     whether a field, a case or a parameter can be added later without breaking callers, whether the binary,
     wire or stored form stays compatible, and what it ties the project to, such as a dependency's types in its
     signature or an ordering or timing callers will come to rely on.
   - **Tight edges.** Only what is meant to cross it does. Nothing leaks out: internal types, storage or
     library details, error types from below, or state callers can reach around. Nothing leaks in: an extension
     can't reach internals, change shared state, or break the host's invariants beyond what the contract allows,
     and what it may do is stated. The smallest surface that serves the real callers wins, because adding to an
     interface later is cheap and taking away is not.
5. **The other decisions that are hard to change** once something is built on them: the shape of the data and its
   stored form, identity, where history and provenance live, whose needs win in a conflict, and who runs the thing
   and answers for it.
6. **A simpler shape, and what already exists.** Look as hard for what should come out as for what is missing
   (rule 7): a concept that merges into another, a special case a general rule already covers, a part, mode or
   option nothing needs. Look for what already does the job: a helper, a rule, an extension point, a config entry,
   a library, a pattern or a system. Search the repository first, then its dependencies and sibling repositories.
   When a new class, option or part could be a small entry in an existing mechanism, name it and show roughly how
   using it would look. Flag code copied from elsewhere with small changes instead of shared.

A finding under 4 or 5 is usually hard to change, which raises its priority (see [Rating](#rating)).

### A code change

After the design of the solution:

1. **Correctness.** Check the logic and the conditions: wrong defaults, off-by-one errors, and missed null or empty
   cases. Check concurrency, transactions and data integrity. Look for errors that are swallowed, resources that
   aren't released, and code that disagrees with its own names or comments.
2. **Security and access control** ([principles.md](principles.md#security)).
3. **What it breaks for others.** Compare the size of any new problem with the problem being solved, and say
   plainly when the trade isn't worth it. For the callers, dependent repositories and users who pick it up:
   - **Delivery:** how they get it (an automatic deploy, a version bump, a transitive update) and who has to act.
   - **Compatibility:** of APIs, schemas and stored formats, and whether a break is loud (a clear error) or silent
     (different behaviour with no signal). Failures that used to be loud and are now silent count too.
   - **Who and how many,** when a quick search can tell.
   - **Migration:** what an affected consumer has to do, whether it's written down, and whether they can opt out
     or roll back.
   - **Justified or avoidable:** a break is fine when it's the point of the change and the migration is
     reasonable. When it isn't the point and there's a way around it, such as keeping the old default, a flag, a
     shim, or a gradual rollout the project already has, suggest it concretely.
4. **Tests.** Would the checks that run on every change catch the main ways this one can fail? Look at which suites
   actually run and whether they exercise the changed paths, configurations and versions. Watch for tests that pass
   without exercising the change. When that isn't enough, say what more is needed (a new test, a manual run on a
   real consumer) and what it should check. Suggest rollout steps only where the project has them.
5. **Quality,** kept brief and after the findings above. Departures from the conventions (module boundaries, error
   handling, logging, configuration) that have functional consequences, with an existing example to follow. Large
   functions and deep nesting that hide behaviour, and dead code. Side effects: shared state changed on the side,
   work done at import or load time that should be lazy, hidden I/O or network calls, and public behaviour widened
   more than the change needs. Performance.
6. **Docs.** Look for what is now wrong, and for what a user, an operator or a developer needs and can't find
   ([docs.md](docs.md)).

### A design

After the design of the solution:

1. **The four kinds of finding** in [product.md](design/product.md#reviewing-a-step): contradiction, gap, ambiguity
   and unneeded. Each finding quotes the statement it challenges. The test is whether fixing it would change a
   statement at this level.
2. **The framing.** Who else the design touches beyond its owner: users, operators, the people who pay for it,
   fund it or answer for it, the team next door. Where the starting point steered the result: a part designed first
   that leaks its limits into the rest, examples and measures all drawn from the owner's own cases.
3. **The surfaces it touches,** judged against [ux.md](design/ux.md), [cli.md](design/cli.md) and
   [api.md](design/api.md).

### A technical design

After the design of the solution, and with the four kinds of finding above:

1. **The facts.** Whether what it says exists today, and how things are built and run here, was found or assumed:
   each has a source a reader can open. A technology with no look at what is used here is a finding, however
   good the technology.
2. **The choices.** Each technology says where its choice comes from. Each has proof a reader can open that it may
   be used here and does what is expected of it; "widely used" is not proof. One off the usual way here says what
   the usual way can't do, by a fact, what the exception costs, and that the owner agreed. One without those is a
   finding.
3. **The components.** Each has one job and a promise it carries, and each promise from above has a component.
   A fact with two writers, or a contract left open, is a finding.
4. **The migration.** Where something is replaced: how the two live side by side, how data and users move, and
   the way back. A design that describes only the end is missing a section.
5. **Walk it** as [architecture.md](design/architecture.md#checking-it) says.

### A plan

The order of the steps and what each one depends on. How each step is checked and how it is undone. What has to be
set up and what has to be run. What is still unknown, and which step finds it out.

### A work plan

Walk it as [planning-work.md](planning-work.md#checking-a-plan) says. Where it first works end to end, and whether
its last step is a join. Whether each work item grows something that already runs, and could be taken by someone
who was not in the design without designing anything. Whether what the design's technologies take to obtain was
found or assumed. A part of the system the plan leaves for a work item to decide is a finding against the design,
not the plan.

## Rating

Rate each finding twice, then derive its priority from both ratings.

**Impact,** if the subject ships as it is:

| Impact | What it means |
| --- | --- |
| Critical | Data loss or corruption, a security hole, a broken main path, a failing required check, or it can't do what it's for |
| High | Wrong behaviour in normal use, a part that doesn't do its job, or a design in the wrong place |
| Medium | A bug on a less common but reachable path; a real but bounded cost; code that isn't needed when taking it out would make the change clearly smaller |
| Low | Rough edges a user can work around, docs that are now wrong, dead code, duplication, a small unneeded guard or option |

**Cost to change later,** counting the code plus anything it has written or that others have built on:

| Cost | What it means |
| --- | --- |
| Hard | One-way: a stored format, a schema, a contract others build on, a boundary many places reach through, data already written wrong |
| Medium | Several owned call sites to move |
| Easy | Local, or isolated behind an interface so the change stays in one place |

**Priority** starts from impact: critical is P0, high is P1, medium is P2 and low is P3. It moves one step higher
when the cost is hard. It moves one step lower when the cost is easy, unless the impact is critical. It always stays
within P0 to P3. So a choice that looks important but sits behind a good interface ranks below one that will be
expensive to undo.

| Priority | What happens to it |
| --- | --- |
| P0 | Blocks: the subject doesn't merge or ship until it's fixed |
| P1 | Fix it before merging, unless the owner accepts it with a reason |
| P2 | Fix it now if it's cheap; otherwise record it where the project tracks work |
| P3 | The author's call |

Rules for rating:

1. **Never rate a finding above what the scale says.** When unsure between two levels, pick the lower one and say so.
2. **Docs are never above low impact.** A missing doc is a finding, but it doesn't block.
3. **A missing test is medium only when a regression would be serious and nothing else would catch it.** Examples are
   the test for the bug this change fixes, or a test for a security or data-integrity path. Other missing tests are
   low.
4. **A nit is taste.** It sits outside P0 to P3. Leave it out.
5. **The bottom of P3 is a sign to drop it.** Rating is there to spend the reader's attention on what matters. A
   finding that only just makes P3, a low impact that is easy to change, usually fails rule 9: drop it rather than
   report it.

## Giving the feedback

### The report

In this order, leaving out any part that's empty:

1. **The verdict,** in one sentence: whether it's ready, and the main reason. For example: "Needs changes: the
   approach is right, but it breaks the importer on old files and nothing tests that." For a design step: whether
   the step stands.
2. **What was reviewed,** in one line: the subject, the level, and the rules it was judged against. This lets the
   author correct a wrong reading before acting on the findings.
3. **The findings,** highest priority first. Number them across the whole list, so the author can answer by number.
4. **Parked,** at most three lines. These are thoughts below the level, worth remembering, that need no action now.
5. **Checked and sound,** if useful: one line per area you checked and found nothing in. This shows what the
   silence covers.
6. **Dropped,** only when you merge several reviews: one line per finding you dropped, with the reason.

### One finding

Each finding has these parts:

- **The priority,** with the impact and cost behind it: `P1 (high, hard)`.
- **Where:** `path:line`, or the statement quoted.
- **What is wrong,** in one or two sentences.
- **A concrete scenario:** the input, state or actor that leads to the wrong result. "This could be a problem" isn't
  a scenario.
- **The change you suggest:** the smallest one that fixes it, in the subject's own terms. This is a proposal. The
  author takes it or leaves it.
- **The rule it rests on,** when there is one.
- **Your confidence,** when you couldn't confirm the finding in the subject.
- **Who raised it,** when several reviewers ran. If they rated it differently, show the spread: "P1; one reviewer
  said P2."

For example:

> **2. P1 (high, hard)** `store/orders.rs:88`. Orders are saved with the local time zone's offset dropped, so an
> order placed at 23:30 in UTC+2 is stored on the wrong day and the daily totals are wrong. Store UTC and convert
> on display. Data written now would need a backfill to fix later. Rests on principles.md, Data 2, "Store UTC everywhere".

### Writing it

1. **Short.** Someone busy should get the gist in under a minute. A summary gives each finding a line or two, and
   the detail comes after.
2. **No praise, no summary of the subject back to its author, no preamble.**
3. **Correctness and impact come first,** then quality. Keep quality findings brief.
4. **Plain words.** Say what happens, not how bad it is.
5. **Merge duplicates.** The same issue raised by several reviewers becomes one finding, tagged with who raised it.
   Check each rating against the scale and pick one.
6. **Suggest; don't act.** The reviewer changes nothing. The author picks which findings to act on.

### Answering a review

1. **Answer each finding by number:** accept it, or decline it with a reason.
2. **A declined finding, with its reason, goes to the next round,** so it isn't raised again unless the reviewer
   thinks the reason is wrong and says why.
3. **The next round checks the fixes:** whether each one is complete, and whether it adds a new problem. It re-reads
   the rest only where a fix could interact with it.
4. **Stop when a round finds nothing worth fixing.**
5. **A finding worth keeping everywhere becomes a rule** in this base ([README.md](README.md#rules-for-this-base)).
