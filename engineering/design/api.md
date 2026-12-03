# Designing an HTTP API

How an API should be shaped: the contract, errors, paths and handles, writes and concurrency, responses, lists,
time, authentication, health. Read it when designing or changing an endpoint. The libraries are in
[stack.md](../stack.md#server).

## The contract

1. **The API is the product.** The web app is one client and the CLI another; nothing in the API is for one client
   only, except cookie authentication for the browser.
2. **The spec is checked in and reviewed.** Code-first OpenAPI generated from the handlers, committed as a file,
   with CI failing on drift, so a change to the generated file is a reviewed API change. Client types are generated
   from it and never hand-written.
3. **A versioned base path,** `/api/v1`, JSON over HTTPS.
4. **Breaking changes are additive or versioned.** Never rename or remove a field in place. A new enum value is
   additive, so clients tolerate values they don't know in sets they only read; a set the server reads stays strict.
5. **Request bodies refuse unknown fields,** so a misspelt field fails instead of saving nothing.

## Errors

1. **One shape everywhere:** `application/problem+json` with the HTTP status, a stable machine-readable `code` and a
   human message. Clients branch on `code`, never on the message.
2. **Mapped in one place,** exhaustively, from the error variants, so an unmapped variant fails the build.
3. **The categories:** the caller's input (`400`, `422`); not allowed or not visible (`404`, see below, and `403`
   only where existence is already known); a rule or a stale version (`409`); a dependency down (`503`); a bug
   (`500`, with only the request ID).
4. **Standards keep their own format.** An OAuth token endpoint answers in the RFC's shape so every client library
   understands it; the server's own failures there are still problem responses.

## Paths and handles

1. **Paths name things by readable handle** (a slug, a username, a short key), responses carry both the `id` and
   the handle, and request bodies refer to things by ID, since clients have the objects in hand.
2. **Every handle follows a fixed word** (`/teams/{team}`), so no name is reserved.
3. **A handle that's malformed or names something the caller can't see is `404`.** Don't leak existence.
4. **Creating takes an optional handle,** derived from the name when left out, with the race on uniqueness handled
   in the write.

## Writes and concurrency

1. **Updates are `PATCH` with a partial body and the expected `version` in `If-Match`;** a stale version is `409`.
2. **Declarative endpoints take no `If-Match`:** archive, unarchive and membership say what something should end
   up as, so repeating or racing them is safe, and an already-applied write succeeds.
3. **Every write and its audit entry commit in one transaction,** when the product has an audit log.
4. **A write that invalidates other rows bumps their versions,** so an edit made from the old value fails with a
   conflict instead of undoing the change.
5. **A fixed lock order** where a write touches several aggregates, written down in architecture.md, and locking
   reads where the database's isolation level needs them.

## Responses

1. **Ready to show.** Labels, flags and derived values are computed on the server in the request's context:
   `due: { at, firm, label, overdue }`, "4 days ago", a group code the client has headings for. Clients compute
   nothing but text search over what they hold.
2. **`allowed_actions` on every resource,** so clients never re-implement role or state rules to decide what to
   show.
3. **The whole aggregate,** so a client re-renders from one response after any change: a team with its members and
   their actions, a record with its children. `null` for unset values, never a missing key.
4. **Who did what** as a reference to the user plus a label, not a bare ID.

## Lists

1. **Cursor pagination** for lists that grow without bound.
2. **The whole collection at once** where the size is bounded and ranking or grouping needs every row. Write the
   size assumption down, and the plan for when it no longer holds.
3. **Filters and sorts on the server,** because they decide what's pinned and grouped; text search may stay on the
   client, over what it holds.
4. **Hidden counts in the response,** so a client can say how many rows a filter left out.

## Time

1. **Store and send UTC.** Every client sends its IANA timezone in a header, and the server computes every label and
   day boundary in it. A date without a time means the end of that day in the request's timezone.
2. **A stable order comes from a frozen `as_of`,** returned with the first page and echoed by the client, not from
   server state; the server ignores one older than about a day.

## Authentication

1. **A session table with hashed random tokens** for the browser, in a secure cookie, with a custom header as the
   CSRF defence, since a cross-site form can't set one.
2. **Bearer tokens for every other client,** from the server's own OAuth 2.0 authorization-code flow with PKCE:
   public clients registered in code with loopback redirect URIs, short-lived access tokens, refresh tokens
   rotating in families where reuse revokes the family.
3. **A bearer token resolves to the same principal as a cookie,** and skips the CSRF header, which is a cookie
   problem.
4. **Sign-in attempts are limited** per account, and a locked-out user is told how long.
5. **External identity (OIDC)** maps onto the same session, with a username step on first sign-in when the product
   has usernames.

## Health

1. **`/healthz` says the process is up; `/readyz` says its dependencies answer.**
2. **Every response carries a request ID** that the logs carry too.
