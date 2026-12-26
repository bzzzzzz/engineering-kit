# TypeScript and React

How to write the web app so the [principles](../principles.md) hold. Read it before writing or reviewing
TypeScript. The libraries are in [stack.md](../stack.md#web-app); how the interface should behave is in
[design/ux.md](../design/ux.md).

## Language

1. **Strict mode, no `any`.** `strict: true` and `noUncheckedIndexedAccess`. `unknown` plus narrowing at the
   boundaries.
2. **Never hand-write API types.** Generate them from the API document, check them in, and regenerate in CI; a diff
   fails the build. Code imports the generated types, and nothing else describes the API.
3. **ESLint and Prettier in CI,** with no warnings. The type check runs for every build mode the app has.
4. **One source for each shared value:** a label, a breakpoint, a colour token or a storage key is a named export
   in one module, imported where used.

## State

1. **Server state lives in TanStack Query.** Don't copy it into component state or a global store. Local state is
   for UI only: what's open, what's typed, what's focused.
2. **The URL is the state** for anything a person would link to or reload into: the current record, the view, the
   filters, the selected tab. Each gets its own path or search parameter, so Back works and links can be shared.
3. **Optimistic updates only where the server agrees.** Roll back on an error, and always re-render from the
   server's response, since it may differ from what was sent.
4. **A failed refresh keeps the data on screen** and says it may be stale; it never blanks a page that was
   showing something.
5. **An unsaved draft survives a refetch, a remount and someone else's save.** Keep the draft apart from the
   server value and merge on purpose.

## Components

1. **Keep components thin.** No business logic: a component that computes something about a record is doing the
   server's work ([principles.md](../principles.md#boundaries)). Clients render what the server returns and show
   or hide actions only from what the server says is allowed.
2. **One component per behaviour,** reused at every width. The phone and the wide screen differ in presentation,
   not in components ([design/ux.md](../design/ux.md#one-app-at-every-width)).
3. **Behaviour from React Aria Components, looks from Tailwind.** Don't reimplement a dialog, a menu or a list's
   keyboard handling.
4. **Design tokens in `@theme`,** never a raw colour in a class. Light and dark come from the tokens, not from
   `dark:` pairs.
5. **Accessibility is part of done:** semantic HTML, full keyboard support, visible focus, labelled controls,
   `prefers-reduced-motion` honoured for every animation.
6. **A comment says why in its own words.** Cite a doc sparingly, as a judgement call: when the reason is a
   mechanism or a rule too long for a comment and shared by many places, not in place of the reason. A citation
   names a permanent doc by file name and section (`ux.md, Across interfaces`), so it survives a doc restructure or a
   folder move. Never a doc in `docs/dev/work/`: it goes once the work is built.

## Tests

1. **End to end with Playwright for the golden paths,** at every width the app supports and in every build mode,
   against the real server. Each test makes its own account and data, so tests run in parallel and share nothing.
2. **Everything else is tested below the UI,** on the server, where the logic is.
3. **The type check and the lint are tests.** They run in CI on every pull request.
