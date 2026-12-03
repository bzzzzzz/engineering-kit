# Rust

How to write Rust so the [principles](../principles.md) hold: tooling, naming, structure and types, inputs,
function bodies, errors, async, logging, layout and tests. Read it before writing or reviewing Rust. Which crates
to reach for is in [stack.md](../stack.md).

Two terms: **flows** are the functions that decide what happens and own what the caller sees, such as HTTP handlers
and use cases. **Operations** are functions that do one job and return a result.

## Tooling

1. **Clippy and rustfmt are law.** CI runs `cargo clippy --workspace --all-targets --locked -- -D warnings` and
   `cargo fmt --all --check`. rustfmt uses edition 2024 and a maximum width of 120. Allow a lint only locally, with
   a comment explaining why.
2. **Workspace dependencies.** Versions are declared once, in the root `Cargo.toml`; member crates use
   `{ workspace = true }`. `Cargo.lock` is committed and CI builds with `--locked`.
3. **Features for optional parts:** a database driver, profiling, a build that leaves a subsystem out. Not runtime
   flags.
4. **No `unsafe`.** `#![forbid(unsafe_code)]` in every crate. A dependency that expands to `unsafe` in your code,
   as some proc macros do, is out.

## Naming and docs

1. **Name types after what they hold.** No catch-alls: `Info`, `Data`, `Details`, `Context`. A type that is hard to
   name is doing too much. Explicit but not verbose: `OrderPatch`, not `Patch` or `UpdateOrderRequestBodyPatch`.
2. **Functions start with a verb** that shows whether a call is cheap or does real work: `load_policy`, not
   `policy`. Exceptions: simple getters keep the noun (`order.state()`); predicates read as questions
   (`is_closed`, `can_reopen`); constructors say what they build (`new`, `with_parts`); conversions follow `to_`,
   `as_` and `into_`.
3. **Doc comments say what the name can't:** units, when a field is `None`, what a return value means, when a
   function fails, and what it touches outside its arguments. Skip them when they would only repeat the name.
   Public items in the core and the use-case layer are documented.
4. **Module docs say what the module owns, and why it behaves as it does, in their own words.** Cite a doc
   sparingly, as a judgement call: when the mechanism is too long for a comment and shared by many places, not
   in place of the reason. A citation names a permanent doc by file name and section (`architecture.md,
   Handles`). Never a doc in `docs/dev/work/`: it goes once the work is built.

## Structure and types

1. **One concept, one type.** Don't keep two structs for the same thing.
2. **Inputs and outputs stay separate:** request types, core types, entities and response types, converted at the
   layer boundaries ([principles.md](../principles.md#boundaries)).
3. **Newtypes for IDs and units:** `OrderId`, `Timestamp`, not bare `Uuid` or `i64`, so arguments can't be swapped.
4. **Enums for closed sets** (states, permissions, audit actions, error codes) with exhaustive `match`, so a new
   variant breaks the build where it matters. No `_ =>` arm over a set you own.
5. **Dependencies point inward,** enforced by crate boundaries: the core crate depends on nothing in the workspace,
   and the storage and HTTP crates never depend on each other.
6. **Shared API types in their own crate** when more than one binary speaks the API, with no IO and no dependency
   beyond the core, so a client never links the server.

## Inputs

1. **Functions don't reach for what they need.** Only IO functions read config, environment variables, files, the
   clock or the database. Everything else receives values, or a repository or client, from its caller.
2. **Gather the environment early.** The binary reads config once, builds the pool, the clients and the clock, and
   passes them down through state. A library crate with a thin `main` takes a `Deps` struct, so tests pass fakes.
3. **Be explicit about needs.** A missing required input is an error, never a guessed default.
4. **Nothing to do is success.** A write that is already applied returns `Ok` and says so.

## Function bodies

1. **Read top to bottom.** Branches return early so the main path stays unindented.
2. **Don't repeat work across arms.** When arms differ only in a value, compute the value in the `match` and do the
   work once.
3. **At most one level of shallow nesting.** Anything deeper or longer is a private function waiting to be named.
4. **Concurrent work in three phases:** dispatch every job, collect the results, interpret them together.
5. These are defaults; bend them when the linear shape genuinely doesn't fit.

## Errors

1. **Typed errors with `thiserror`,** one enum per crate or layer, whose variants say what happened and carry the
   safe context: `OrderError::ReopenWindowExpired { order_id, closed_at }`, not a string. `anyhow` only in `main`
   and tests.
2. **No `unwrap` or `expect` in non-test code,** except on a proven invariant, each with a comment. Propagate with
   `?`.
3. **Keep the source.** Wrap only to add context, keep the original as `#[source]`, and let `Display` describe
   only its own layer.
4. **Classify at the edge,** in one exhaustive `match` from error variant to status and stable code, so an
   unmapped variant doesn't compile ([principles.md](../principles.md#errors)).
5. **A warning is not an error.** Return it in the result.

## Async

1. **tokio is the runtime. Keep async at the edges:** the core is synchronous. Code that must also run on another
   executor, such as a WebAssembly build, uses only what every executor has, such as task-locals, and the rest stays
   behind features.
2. **Never block inside async code;** CPU-heavy or blocking work goes to `spawn_blocking`.
3. **Borrow, don't clone, in hot paths.** Elsewhere, clarity beats micro-optimisation.

## Logging and tracing

1. **Structured `tracing` only,** levels from `RUST_LOG`. Each request gets a span carrying its request ID, user
   and route.
2. **Log inside the operation,** outcomes as well as events, at `INFO` for substantial work with what it produced
   (`rows_switched=12`), and once per failure ([principles.md](../principles.md#operations)).
3. **IDs are fields, not text:** `order_id = %id`, never formatted into the message, so one query finds every event
   for a record. Keep values lazy: fields or format arguments, never a string built before the macro.
4. **Never log secrets.** No default `#[instrument]` argument recording: `skip_all` and record chosen fields.
5. **Short, stable span names** (`rank_items`, `load_orders`). Debug-only spans are `DEBUG`.

## Layout

1. **Source is a tree, not a flat list.** Group modules by feature or layer, and split a directory when it gets
   crowded: `api/src/orders/` with its handlers, `api-types/src/orders.rs` with its types.
2. **Code goes in the lowest crate that can own it.** A rule that needs no IO belongs in the core, not in a handler.
3. **A binary is a library with a thin `main`:** `main` gathers the environment and calls `run`, which returns the
   exit code, so the whole program is testable.
4. **Read before you move.** Read the module end to end and understand its layer before moving or renaming types.

## Tests

1. **Unit tests in `#[cfg(test)] mod tests`** in the same file; integration tests in the crate's `tests/`; shared
   helpers and fakes in a test-only module.
2. **Async tests use `#[tokio::test]` and return `Result<()>`.**
3. **Arrange, Act, Assert,** in that order, visibly.
4. **Assertions use `googletest` matchers,** so a failure shows both sides.
5. **Tracing in tests is initialised once per test binary,** through a `std::sync::Once` in the shared harness, with
   the level from `RUST_LOG`. Not `ctor`: it expands to `unsafe`, which `forbid(unsafe_code)` rejects.
6. **Property tests with `proptest`** for invariants; **table tests** for access control and anything with a matrix
   of cases.
7. **Integration tests run the real stack:** the real router on in-memory SQLite, served on a local port when the
   thing under test is a client, checking stdout, stderr and the exit code.
