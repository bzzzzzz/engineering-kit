# Principles

The rules every project follows, whatever the language or the product. The language files
([rust.md](languages/rust.md), [typescript.md](languages/typescript.md)) say how to apply them in each language,
and the design files ([ux.md](design/ux.md), [cli.md](design/cli.md), [api.md](design/api.md)) how to shape each
kind of surface. A repository copies the sections that apply into its `docs/dev/engineering-principles.md`
([docs.md](docs.md#engineering-principlesmd)).

**Departures are written down.** These rules are the default. A change that can't meet one yet, such as a rollout
that needs stages or a build that still leans on the machine it runs on, goes ahead with a note kept next to its
design: why the rule can't be met, who owns and reviews the exception, how to recover if it goes wrong, and when the
old way goes away. Without that end date, a temporary exception quietly becomes permanent. A departure is narrow: a
staged rollout still keeps every change compatible, and a transition period doesn't make an undeclared input
declared. If the note can't answer these questions, narrow the change or fix the tooling instead. A project that
departs for good says so in its own principles doc, as an override.

## General

1. **Simple first.** Write the most direct code that meets the requirement. Add an abstraction when there is a
   second real use for it, not a guessed one. Between two changes that meet the requirement, the smaller one wins.
   Every other rule in this file says how to build a thing the project needs; none of them is a reason to build
   one it doesn't need yet.
2. **Build for the cases that happen.** Handle a case when a real caller or real data can reach it and the plain
   behaviour would be wrong. No guard for a state the types or the boundary check already rule out, no fallback
   that hides a failure which should surface, no option nobody asked for, no compatibility path for data or callers
   that don't exist. Check once, at the boundary, and trust it inside.
3. **Open first, restrict on evidence.** A limit nobody asked for, on what the owner or their own tools may do,
   waits until use shows where it belongs: an allow list, a cap, a timeout, a narrowed mode. The first version is
   open and a note says what to tighten. The exception is harm that can't be undone or that reaches someone else,
   which the [Security](#security) rules cover: they protect one person from another, not a person from the tool
   they run themselves.
4. **One source of truth.** Each fact lives in one place: a rule in the core, a type in the API contract, the schema
   in the migrations, a command in the README, a tool's version in the lockfile, an artifact's identity in the
   output of the part that made it. Everything else receives it as an input or derives or generates it, and never
   keeps its own copy in a script, a workflow or a machine image. Generated files are checked in and checked for
   drift.
5. **Make invalid states unrepresentable.** Use types to rule out bad data rather than checking for it later. An
   order that shipped has a `shipped_at`; an order that hasn't can't have one.
6. **Fail loudly and early.** Validate at the boundary and reject bad input with a clear, stable error. Never
   silently coerce or guess.
7. **Small, reviewable changes.** One concern per change. A refactor goes in a separate change from the behaviour
   it makes room for.
8. **Boring technology.** Prefer well-known, maintained libraries ([stack.md](stack.md)). Every dependency justifies
   its weight and is pinned through the lockfile.
9. **Document the why.** Code says what it does. Comments and design docs say why, especially where the obvious
   approach was rejected ([docs.md](docs.md)).
10. **Delete dead code.** Version control remembers it. Don't comment it out, and don't leave a flag on that nobody
   turns off.

## Parts and flow

These rules hold at every level. A part is anything that does one job: a function, a module, a service, a job, a
step of a pipeline. Its driver is whatever runs it: the calling function, the program's entry point, the pipeline.
[Boundaries](#boundaries) says how the rules apply inside a program's code.

1. **A part does one job, at one level.** Everything a part does serves the job its name says, and its only effects
   are the ones that job is: a ranking function doesn't write, a build doesn't publish, a deploy doesn't bump
   versions. An effect anyone else can see, such as a write, a publish or a message sent, is a declared output,
   never something done on the way. A part works at one level of abstraction: it says what happens in terms of the
   parts one level below and leaves the how to them, so a release runs "build", "publish" and "deploy" rather than
   their commands inline, and a request handler calls the core rather than building SQL.
2. **A part's environment is an input too.** Everything a part uses reaches it as an input: values and clients, the
   clock and the random source, and also the runtime, the tools and their versions, the operating system, the
   locale and timezone, the certificates and the machine. Each is declared and pinned, never picked up from
   whatever is installed where the part happens to run. Machines are disposable, so a part that works on only one
   of them has an input nobody declared.
3. **Ask for the narrowest input.** Name exactly what the part uses: a clock rather than the application context, a
   token store rather than the database, a tool at a version for an architecture rather than "a standard Linux VM".
   A narrow input can be met in more ways and faked in a test, and when it changes, the change shows.
4. **A part's inputs and outputs are its interface.** A part runs on its own, from explicit inputs to explicit
   outputs, so it can be run, tested and rerun alone, and a rerun is safe: it gives the same outputs or finds them
   already made. A producer reports the identity of what it made, and
   a consumer takes that identity as an input instead of guessing which one to use, which is why merging,
   publishing, releasing and deploying are separate parts. A new need is a change of interface, made compatibly, so
   one rollout ships it. A change that only works after every client adopts it, or after weeks of soak, isn't ready
   to merge.
5. **Flow goes one way, and one part drives it.** The driver holds the decisions: the triggers, the gates, the
   order and the policy. It tells the parts what to do through their inputs, and a part never calls back to ask
   how to behave. Sibling parts never invoke each other, and there are no cycles. A part that needs a rerun says so
   in its output, and the driver decides whether to feed the flow again.

## Boundaries

1. **Dependencies point inward.** The core holds the rules and depends on nothing else in the project; storage,
   HTTP and the UI depend on it and never on each other. Module or crate boundaries enforce this, not convention.
2. **The core is pure.** No IO, no clock, no randomness in the rules. Time is passed in, so every computation is
   reproducible and every test can pin it.
3. **Functions don't reach for what they need.** Only functions whose job is IO read configuration, the
   environment, files, the clock or the database. Everything else receives values, or a repository or client, from
   its caller.
4. **Gather the environment early.** The entry point reads configuration once, builds the connections and the
   clock, and passes them down. Operations never decide where they connect.
5. **Be explicit about needs.** A required input that's missing is an error, caught before any work starts. Don't
   guess a default or carry on with partial input.
6. **Nothing to do is success.** Repeating a write that is already applied succeeds and says so. Fail only when the
   work is needed and can't be done.
7. **Inputs and outputs stay separate.** Request types, core types, storage entities and response types are
   different types even when their fields match today, because they change for different reasons. Convert at the
   layer boundaries.
8. **Behaviour lives with its data,** at that data's layer. A core type gets methods for the rules, never for IO or
   HTTP concerns.
9. **Functions do what they say and nothing else** ([Parts and flow](#parts-and-flow) 1). A getter doesn't mutate,
   a validator doesn't log an audit entry. A side effect shows in the name or the signature.

## Data

1. **The schema lives in the migrations.** Migrations only go forward, are never edited once released, and each one
   is safe on a populated database.
2. **Store UTC everywhere.** Timezones apply only at the edges, where the client says which one it is in.
3. **Optimistic concurrency on every mutable row.** A stale version gets a conflict error, never a silent overwrite.
4. **Prefer archiving to deleting** for anything a person made. An archive column or a state transition keeps the
   history and the references intact. `DELETE` is for plumbing that isn't domain data, such as ended sessions and
   expired tokens, and even then with the reason written down.
5. **A write and its record commit together.** If the product keeps an audit log, the change and its entry are one
   transaction; if the entry fails, the change fails.
6. **Portable SQL when the product is self-hosted.** Nothing that works on one database and not on the others the
   product supports, and CI runs on all of them. A product that runs on one database it controls can use that
   database's features; its architecture.md says so.
7. **Write down the size assumption** behind any whole-collection read or in-memory computation, and what changes
   when it no longer holds.
8. **Every file written for a program to read carries its format version:** an export or a backup, an import, a
   configuration file, a stored document or blob, a file another tool consumes. A top-level `version` field from the
   first release, so a breaking change to the schema can tell old files from new and convert or refuse them, with
   a message naming the version it found. An API has the same rule through its versioned path
   ([api.md](design/api.md#the-contract)).
9. **The format version counts breaking changes only.** A change is breaking when a reader that exists today would
   misread the new file or fail on it: a field renamed, removed, retyped or given a new meaning. Adding an optional
   field isn't, because the reader ignores fields it doesn't know and defaults the ones that are missing, so it
   keeps the version. A breaking change bumps it, and the reader keeps reading the old versions or says plainly that
   it can't. A version bumped for every addition makes old readers refuse files they could have read.

## Errors

1. **Typed errors.** Each layer has an error type whose variants say what happened and carry the safe context, not a
   string. A catch-all error type is for the entry point and tests.
2. **Keep the source.** Wrap an error only to add context (which record, which step), and keep the original as its
   source. Never wrap just to change the type. A message describes only its own layer.
3. **Classify at the edge.** Operations return errors as they are. One place at the boundary maps them to what the
   caller sees, exhaustively, so an unmapped variant doesn't compile or fails a test. The categories: the caller's
   fault, not allowed, a conflict with a rule or a stale version, a dependency unavailable, and unexpected.
4. **Unexpected means a bug.** The caller gets a request ID and nothing else; the details go to the log.
5. **A warning is not an error.** Something non-fatal to report goes in the result. Only errors fail a request.
6. **Log a failure once,** where it is detected, at a level matching its severity. Callers that propagate it don't
   log it again.
7. **Recover completely or stop.** A part that hits a problem either recovers to the result it would have reached
   without it, or stops and reports the problem with its cause. Nothing in between: no swallowed error, no retry
   that hides a fault, no fallback that quietly produces something different, no partial output presented as
   complete. Retrying a dependency that is briefly unavailable is recovery when the retry reaches the same result.

## Security

1. **Deny by default.** Every operation checks a permission before doing anything. An operation without a check
   fails the access-control test.
2. **Don't leak existence.** Someone who can't see a thing gets "not found", not "forbidden".
3. **Scope every query** to what the caller may see. An ID from the request is never trusted on its own.
4. **Never log secrets:** no passwords, tokens, cookies or client secrets in logs, errors or audit diffs.
5. **Vetted cryptography only:** argon2id for passwords, PKCE for authorization codes, random tokens stored as
   hashes. Never roll our own.
6. **Insecure defaults are bugs.** Secure cookies, CSRF protection and strict CORS are on unless explicitly turned
   off, since someone else will run this.
7. **Text from other people is shown, never run.** Names and titles come from other users: escape them for the
   medium they go to, whether HTML, a terminal or a shell.
8. **Limit sign-in attempts** per account, so a password can't be guessed, and tell a locked-out user how long.

## Testing

1. **Test behaviour, not implementation.** Tests go through public functions and endpoints.
2. **Every bug gets a regression test** before the fix.
3. **Real databases, no mocks.** Integration tests run against the databases the product supports: a fast local one
   on every run, the rest in CI.
4. **Fast and hermetic.** Tests take an injected clock, and an injected random source when they check random
   values, use no network, and don't depend on order. Each test makes its own data, so tests run in parallel.
5. **Property tests for invariants:** determinism, stability under edits that shouldn't reorder, no cycles.
6. **A table test for access control:** every endpoint as each role and against each read-only state, with the
   expected statuses from the permission table, so an endpoint added without a row fails.
7. **The contract is tested:** the API document and the generated client types are checked in, and CI fails when
   either changes without being regenerated.
8. **End to end for the golden paths only,** against the real binary, at every width the product supports.
   Everything else is tested lower down.
9. **Testable by design.** Operations take plain values, repositories, a clock and a random source from their
   caller, so tests use plain values and fakes instead of patching globals.

## Operations

1. **One binary, one configuration.** Configure through environment variables, with every option documented and
   validated at startup.
2. **Fail at startup, not at runtime.** Bad configuration, an unreachable database or a failed migration stops the
   process with a clear message.
3. **Observable by default:** health and readiness endpoints, structured logs, and a request ID on every response
   so a user can quote it.
4. **Structured logging only,** with the level set from the environment. Each request gets a span with its request
   ID, user and route. Logs are diagnostics, never a substitute for a response.
5. **Log inside the operation.** The function that does the work logs it; callers log only what the callee can't
   know. No generic started/finished wrappers.
6. **Log outcomes, not just events.** A substantial operation logs its start and its result, with what it produced,
   such as `rows_switched=12`. IDs are fields, not text, so one query finds every event for a record.
7. **Shut down gracefully.** On a stop signal, drain in-flight requests.
8. **Reproducible releases.** Builds come from a tagged commit with a locked dependency tree. Release notes call out
   migrations and anything an operator must do.

## Dependencies and tooling

1. **The formatter and the linter are law.** CI runs both with warnings as errors. A lint is allowed only locally,
   with a comment saying why.
2. **Versions are declared once,** at the workspace root, and the lockfile is committed.
3. **Optional parts go behind features or build flags,** not runtime switches nobody turns off.
4. **Generated files are checked in** and regenerated in CI, which fails on a difference.
5. **A new dependency is a reviewed change.** The pull request says what it's for and why the standard library or
   an existing dependency doesn't do.

## Changes

1. **Every pull request passes every check** the repository defines: formatter, linters, type checks, test suites,
   drift checks.
2. **The docs change with the code.** A pull request that makes a doc wrong fixes the doc in the same change, by the
   rules in [docs.md](docs.md).
3. **A pull request description says what changed and why,** how it works where that isn't obvious, what's left for
   later, and how it was checked.
4. **Read before you move.** Read the module you're changing end to end, and understand its layer, before moving or
   renaming anything.
