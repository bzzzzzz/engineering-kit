# Stack

The technology I reach for first, by need, with the reason and when something else is the better choice. A project
records its own choices in its architecture.md ([docs.md](docs.md#architecturemd)); this file is what it starts
from. These are preferences, not musts: a reason to differ is fine, written down in the project's decisions.md.

## Languages

| Need | Choice | Why | Not when |
| --- | --- | --- | --- |
| A server, a CLI, anything that ships | Rust, stable, edition 2024 | Types that rule out bad states, one static binary, no runtime to install, and the same code compiles to WebAssembly | A throwaway script or glue, where Python is quicker |
| Scripts, tooling, glue | Python 3, standard library first | Everywhere already; the stdlib covers files, JSON, subprocesses and HTTP | A dependency tree would appear; then it's a program and gets Rust |
| Anything in a browser | TypeScript, strict | The one language the browser runs, with types | |

## Server

| Need | Choice | Why | Not when |
| --- | --- | --- | --- |
| HTTP | axum on tokio, tower middleware | Boring, typed extractors, the ecosystem's middleware | |
| API contract | Code-first OpenAPI 3.1 with utoipa; client types generated with openapi-typescript; CI fails on drift | The spec comes from the code that serves it, so it can't drift, and clients get types for free | A contract written and reviewed before the code, across teams |
| Data access | SeaORM over sqlx, with the backend chosen from the database URL at startup | Entities, migrations, and a proxy connection for unusual backends such as SQLite in a browser | A service with a handful of hand-written queries; then sqlx alone |
| Databases | SQLite for tests, local use and the smallest deployments; Postgres in production; MySQL when self-hosters need it | SQLite needs nothing installed and runs in memory for tests; Postgres is the production default | |
| Migrations | sea-orm-migration, embedded in the binary and run at startup, with an advisory lock where several instances may start together | One binary, no separate migration step for operators | |
| Passwords and tokens | argon2id; a session table with hashed random tokens; the server's own OAuth 2.0 authorization-code flow with PKCE for non-web clients, refresh tokens rotating in families; OIDC for external identity | Standard, vetted, understood by every client library | |
| Logs | `tracing` with JSON output and request IDs returned to clients | Structured and queryable; one query finds a record's events | |
| Allocator | mimalloc in a binary linked against musl | musl's allocator serialises threads on a lock; mimalloc gave about a third more requests per second on one CPU, for about 16 MiB more at idle | A glibc build, or a tool that runs once and exits |

## Web app

| Need | Choice | Why |
| --- | --- | --- |
| Framework | React with Vite | |
| Server state | TanStack Query | Cache, refetch and invalidation done once; no copies in component state |
| Routing | TanStack Router | Typed routes, and the URL as the state |
| Styling | Tailwind v4 with the design tokens in `@theme` | Light and dark from one place, no `dark:` pairs on every element |
| Components | React Aria Components, unstyled | Accessibility, keyboard and touch handled; one dependency rather than copied code |
| Animation | Motion | Sheet drag, swipe, reorder |
| Icons | lucide-react | |
| End to end | Playwright, at every width the product supports | |
| Types from the API | Generated from the OpenAPI document, never hand-written | |

## Command-line tools

| Need | Choice | Why |
| --- | --- | --- |
| Arguments | clap, derive | |
| HTTP | reqwest with rustls (ring) | No OpenSSL to build or ship |
| Secrets | keyring: the OS keychain, the credential manager or the Secret Service | A refresh token never goes in a plain file |
| Configuration file | TOML with serde | |
| Colour | owo-colors, off when stdout isn't a terminal or `NO_COLOR` is set | |
| Opening the browser | webbrowser | |

## Testing

| Need | Choice | Why |
| --- | --- | --- |
| Rust assertions | googletest matchers | Readable failures that show both sides |
| Invariants | proptest | |
| Database suites | Service containers in CI with a database per test; in-memory SQLite locally | `cargo test` stays free of Docker |

## Packaging and running

| Need | Choice | Why | Not when |
| --- | --- | --- | --- |
| Image | A static binary in a minimal Alpine image | Small, nothing to patch | |
| Local | docker-compose with SQLite on a volume | | |
| Production with little traffic | Google Cloud Run with Neon Postgres, both scaling to zero | Close to nothing when idle, nothing to patch | Steady traffic or a need for local disk; then a machine |
| Static builds | GitHub Pages, published on every merge | | |
| CI | GitHub Actions, with service containers for databases | | |
| Deploy credentials | Workload Identity Federation, no long-lived keys | | |
