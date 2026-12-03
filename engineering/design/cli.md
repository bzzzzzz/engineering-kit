# Designing a command-line tool

How a command-line client should behave: goals, the command shape, naming things, output, errors and exit codes,
configuration, signing in, code layout and tests. Read it when designing or changing a CLI. The libraries are in
[stack.md](../stack.md#command-line-tools), and the Rust rules in [rust.md](../languages/rust.md) apply.

## Goals

1. **The common thing is one short line:** `tool item add "Rotate the certs" --effort s --due next-week`.
2. **It answers the question the app answers,** with the same order and the same reasons, because it's a thin
   client of the same API ([api.md](api.md)): it never computes what the server computes.
3. **Every command works in scripts:** stable exit codes, `--json` with the server's own response, and IDs on
   stdout with `--quiet`.
4. **No prompts, no TUI.** Every command takes all its input from arguments and flags, so it works the same in a
   script and in a terminal. An interactive mode, if ever, is a separate command.

## Command shape

1. **`tool <category> <verb> [<required input>...] [--<option>...]`.** Every command is a category and a verb, and
   the same verb means the same thing in every category: `item list` and `tag list` both list. More typing than
   top-level verbs, but the tree stays the same everywhere; aliases can come once usage shows which are worth it.
2. **Required inputs are positional, options are flags.** Flags-only is for tools called by build systems.
3. **One verb per state change** (`start`, `done`, `reopen`), not `edit --state done`, so there is one way to do
   it and each reads as a sentence.
4. **Nothing given means nothing to do:** the command says so and exits 0. Repeating a command is safe, since the
   server treats an already-applied change as success.
5. **Clearing a field is a `--no-<field>` flag;** adding to and removing from a set are `--tag` and `--untag`.
6. **`--json` prints the server's body unchanged,** so scripts get the documented types and the tool adds no second
   schema. **`--quiet`** prints what a script needs next and nothing else.
7. **The thing a command works in** (a workspace, a project) comes from, in order: a flag, an environment variable,
   a default set by a `use` command. With none set, the command fails and says how to set one; it doesn't guess.

## Naming things

1. **Stable handles, never cached positions.** A record is named by the key the server gives it, which names the
   same record for good, in any shell and on any machine; the tool keeps no cache of the last list. Lists print the
   key beside each row, and `--json` and `--quiet` print keys.
2. **A pasted link works.** A full path names a record elsewhere, and a link without its prefix is the same path.
3. **Names are resolved on the client only where it's cheap and unambiguous:** a tag by name, a choice by label,
   ignoring case. An unknown name fails with the closest existing names and the command that would create it; it
   doesn't create silently, since a typo in a terminal would make something nobody can delete.

## Output

1. **Human output by default:** aligned columns, colour when stdout is a terminal and `NO_COLOR` isn't set.
2. **Every control character in text from the server is shown as U+FFFD** before it reaches a terminal, stdout or
   stderr. Names and titles come from other people, and an escape sequence would run in the reader's terminal or a
   newline forge a row. `--json` prints bytes unchanged when piped; on a terminal it escapes the controls JSON
   doesn't (`\u007f` to `\u009f`), the same value with nothing to interpret.
3. **Results go to stdout; warnings and errors go to stderr.** A reader that stops early (`| head -1`) isn't an
   error: exit 0, no message.
4. **One `Output` value, built in `main` from the flags and passed down.** Only the command's flow function writes;
   lookups and API calls return values and errors and never print.
5. **A footer says what's hidden** and which flag shows it, when a list leaves things out.

## Errors and exit codes

1. **Print the message and the stable code** the server sent, add a hint when there is an obvious next step, and
   exit with the code for the category, so scripts branch on the exit code or, with `--json`, on the problem body
   printed to stderr.
2. **Exit codes are categories,** not `1` for everything:

   | Exit | Meaning | From |
   | :---: | --- | --- |
   | 0 | Done, or nothing to do | |
   | 1 | Unexpected: a bug in the tool, or a `500` with its request ID | |
   | 2 | The command line was wrong | argument parsing, and checks that run before any request |
   | 3 | The request was refused: bad input or a rule | `400`, `409`, `422`, and the tool's own lookups |
   | 4 | Not signed in, not allowed, or not found | `401`, `403`, `404` |
   | 5 | The server couldn't be reached or is unavailable | connection errors, timeouts, `503`, a proxy's `502` or `504` |
   | 6 | The local setup is broken: unreadable config, no keychain | |

   Permission and not found share a code because the server deliberately doesn't tell them apart.
3. **Don't retry a version conflict.** Someone else changed the record between the read and the write; the user
   should look before trying again, and the message says so.
4. **Validate what can be validated before any request,** and make that exit 2.

## Configuration

1. **One file** in the platform's config directory, with few settings: the server, the default thing to work in,
   and its format version ([principles.md](../principles.md#data)). Flags beat environment variables, which beat
   the file.
2. **Writes take a lock and are atomic:** read again under the lock, write a temporary file in the same directory,
   rename it over, so two instances changing different settings both keep theirs and nobody reads half a file.
3. **Unknown settings are refused, not ignored,** naming the setting and suggesting an upgrade if a newer version
   wrote it.
4. **Settings that belong together are written together:** a default record is one server's, so changing the
   server clears it and says so.
5. **Logging goes to a file in the same directory** when the log level is set, never to the terminal.

## Signing in

1. **OAuth authorization code with PKCE through the browser,** on a loopback redirect, receiving an access token and
   a rotating refresh token. The refresh token goes in the OS keychain; without a keychain, sign-in fails (exit 6)
   rather than writing a token to a plain file.
2. **The access token is reused** while it has more than a minute left, so most commands make no token request.
3. **Refreshing takes a lock.** Tokens rotate and a spent one revokes the sign-in, so two instances refreshing at
   once would sign the user out: hold an exclusive lock, read the tokens again under it, and whoever waited finds
   the new pair. A refused refresh forgets the sign-in.
4. **A new sign-in replaces the old one by doing what can fail first and the destructive step last:** verify the
   new token, write the config, save the tokens under the lock, then revoke the old sign-in, best effort. Any
   failure before the save revokes the new tokens, which never reached the keychain, and leaves the old sign-in
   working.
5. **Sign-out revokes on the server first,** and keeps the local tokens if the server can't be reached, so a later
   try still ends it; a `--local` flag forgets them here only and says the sign-in may stay open on the server.
6. **Tokens go only where they were sent.** A plain `http://` server is refused unless it's on this machine;
   requests to this machine bypass the proxy variables; the HTTP client follows no redirects, so a form with a
   token or verifier is never re-sent to another host.
7. **The loopback listener** reads each connection in its own task with a short limit on the request line, since
   browsers open spare connections, and checks `state` itself: only the sign-in's own redirect ends the wait.
8. **An entry the tool can't read doesn't lock the user out:** sign-in overwrites it, `--local` sign-out forgets
   it, and other commands fail with a hint naming those two.

## Code layout

```
src/
  main.rs          gather the environment (Deps::system), start the log, call run
  lib.rs           parse args, build Output, dispatch, report the error and its exit code
  error.rs         every failure, its message, hint and exit code
  config.rs        config file and environment, read once at startup
  client/          the HTTP client: base URL, bearer token, headers, problem+json errors
  auth/            the sign-in flow, keychain, token refresh
  lookup/          resolving names and labels to handles, IDs and values
  commands/
    <category>/    one file per verb or group of related verbs, each with its args struct and run
  output/          human and JSON rendering
```

1. **A library with a thin binary:** `main` gathers the environment and calls `run(args, deps)`, which returns the
   exit code. `Deps` holds the environment, the token store, the browser and the output streams, so tests pass an
   in-memory store, a browser that answers the consent page itself, and buffers.
2. **Shared flags are one struct flattened into every command;** flags that only some commands take are a second
   struct flattened only there, so a flag never shows where it would mean nothing.
3. **The API types are shared with the server,** from a crate with no IO, never hand-written ([api.md](api.md)). A
   value a newer server adds must not break an older tool: enums the tool only reads tolerate unknown values.

## Tests

1. **Lookups are plain functions over plain values,** unit tested.
2. **Integration tests run each command against the real API** on an in-memory database, served on a local port,
   and check stdout, stderr and the exit code. They sign in through the real endpoints, most by seeding the token
   store with tokens they obtained, and the sign-in tests by running the flow with a fake browser.
3. **The sign-in flow's client half** (the listener, the verifier) gets a unit test with a fake authorization
   server.
