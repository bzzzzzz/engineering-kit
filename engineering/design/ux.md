# Designing a user interface

How an interface should look and behave: the principles, one app at every width, overlays, the rules that settle
questions, touch, theme, keyboard, errors, and the walk to do before a screen ships. Read it when designing or
changing a screen or a flow. A project's own `ux.md` says how its interfaces are meant to be used and work
together, not how its screens look ([docs.md](../docs.md#uxmd)); the libraries are in [stack.md](../stack.md#web-app).

## Principles

1. **Consistent look.** One set of tokens for surfaces, ink, accents and state colours, each colour meaning one
   thing everywhere: one for "in progress" and the next action, one for done, one only for what's overdue. A
   control looks the same wherever it appears; a size picker in a dialog is the picker in the detail pane.
2. **Predictable layout.** Every screen keeps the same areas in the same places. Overlays come in two kinds only.
3. **At your fingertips.** Whatever is used several times a session is visible without opening anything: the main
   list, add, the common state changes, search. On a phone it sits within thumb reach at the bottom.
4. **One step ahead.** Whatever the user is likely to do next is one click away, and everything they can do with
   what's on screen is at most two obvious clicks away: open, then act. Keyboard shortcuts come on top of this, not
   instead of it.
5. **Only where it pays.** A suggestion, an extra button or an explanatory line costs attention on every visit.
   Before adding one, check three things: is the next step clear in most cases, rather than one of several guesses;
   does it save more than one click, or prevent a mistake or a loss; would the user miss it if it were gone? If
   not, leave it out. When it earns its place, show it only in the state where it applies, and prefer one quiet
   option to several.
6. **The server decides, the client shows.** The interface never ranks, checks permissions or works out labels; it
   renders what the server returns, shows an action only when the server says it's allowed, and adds layout,
   gestures and animation.

## One app at every width

1. **One app, whose layout changes with the width:** phone under 640 px, tablet 640 to 1023 px, wide from 1024 px.
   Not a separate mobile app, and not a stretched phone or a squeezed desktop at the tablet width: each width gets
   its own layout from the same components.
2. **Navigation:** bottom tabs on a phone, with the primary action in the middle under the thumb and the overflow in
   a More sheet; a narrow rail on a tablet, icons with short labels; a sidebar on a wide screen. The same entries in
   the same order at every width, the account last.
3. **The main list** is full width on a phone with compact rows, beside the rail on a tablet with the wide screen's
   toolbar, and the middle column on a wide screen.
4. **The detail** opens as a bottom sheet over the list on a phone, a panel over the right of the list on a tablet
   with the list still live, and a pane beside the list on a wide screen. On a wide screen the content is one
   centred block that widens when the pane opens, so the menu stays next to what it opens.
5. **Overlays are two kinds:** a centred dialog or popover on a tablet or wide screen, a bottom sheet on a phone.
   Pickers that are lists are rows with a check on the current one.

## Rules that settle questions

1. **Confirmations.** A reversible change acts at once and offers Undo in a toast: a state change, archiving
   something that can be unarchived. A change that can't be undone, or that affects other people, asks first, in a
   dialog or a sheet, and names the object: removing a member, giving up your own admin role, replacing all local
   data, discarding typed text.
2. **Editing lives in the detail.** Rows are for reading, ordering and changing state; everything else is edited in
   the record's own view, where there is room, and each change is saved as it's made.
3. **Every page that edits a list of things** uses one settings layout: a title, a one-line explanation, a way to
   add one near the top, rows that turn into a form when edited, and the rarer actions out of the way, in an
   overflow menu or at the foot of a card.
4. **Shared components differ only in presentation.** The phone sheet's buttons are the wide pane's buttons in a
   bar.
5. **After a session expires, signing in returns the user to the page they were on.**
6. **A new thing says where it landed.** Adding to a ranked or sorted list tells the user the position, from the
   server's own count.
7. **A forbidden control is absent, not disabled.** Read-only states, such as an archived record or a viewer's
   role, show the values and one line saying why nothing can be changed.

## Touch and phones

1. **Targets are 44 px** where the pointer is coarse, and list rows in pickers 52 px. Inputs are at least 16 px so
   iOS doesn't zoom on focus.
2. **Respect the safe-area insets** under the tabs and sheets (`viewport-fit=cover`), and keep sheets above the
   on-screen keyboard: let the page resize for it where the browser does, and lift the sheet by the covered height
   from the visual viewport where it doesn't.
3. **Gestures where the pointer is coarse,** on phones and tablets alike: a row dragged one way completes, dragged
   the other way reveals the other state buttons; a sheet drags down to close, a panel drags sideways, and letting
   go short of the threshold springs back. A tap just after a drag doesn't open anything. Every gesture has a
   visible equivalent.
4. **A scroll is never a press.** Components that handle touch properly (React Aria) over hand-rolled handlers.

## Theme

1. **Tokens in one place,** light and dark from the same names.
2. **System, Light or Dark,** chosen on the account page and kept per browser rather than on the account, since
   it's about the screen; applied by an inline script before the first paint, so a reload doesn't flash.

## Keyboard

1. **Screens work without shortcuts first.** Shortcuts come after, shown as hints on the controls they trigger, a
   hint bar for what's on screen, and `?` for all of them.
2. **Arrow keys move, Enter opens, Escape closes,** in every list and overlay, from the component library rather
   than by hand.
3. **A command palette** (⌘K) once there is something to search across. It needs a server search endpoint, which is
   a design decision of its own.

## Errors and conflicts

1. **A field's error sits under the field.** A page's error sits where the content would be, with the way back.
2. **A version conflict says someone else changed this,** shows the current value, and lets the user reapply; it
   never overwrites silently and never discards what was typed without asking.
3. **A failed refresh keeps the data shown** and says it may be stale. An offline state is one banner, not a
   different error on every page.
4. **An unexpected error shows the request ID** so it can be reported.

## Before a screen ships

Walk the change along every axis and write down what happens on each. An axis that doesn't apply gets one line
saying so.

- Every width, and every build or deployment mode the app has.
- Every role and permission state, including read-only and archived.
- Data states: loading, empty, error, a failed refresh with data already shown, stale data, a version conflict.
- Input states: an unsaved draft when something else saves, refetches or remounts; where focus goes after save,
  cancel, remove and close; keyboard and touch targets.
- Persistence and compatibility: data stored before the change, old links and URLs, other tabs and sessions.
- Cost: requests or work added per user action.
