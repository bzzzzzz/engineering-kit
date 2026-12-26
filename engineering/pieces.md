# Cutting work into pieces

How to cut a change into pull requests that each ship alone. Read it when planning a change that takes several.

1. **Each piece can ship on its own.** This is the rule the others give way
   to. Assume the product is released and deployed after any piece, with
   the rest not yet written, and stays that way for weeks. Nothing breaks,
   and nobody meets half-done work.
   Apply each line below only to what exists: users of a released version,
   stored data outside a developer's machine, clients released separately,
   deployments where versions run side by side or get rolled back. Where
   there is none, say so in the piece's "Shipped alone" line and build no
   compatibility path for it.
   - Users see no half-built feature: no dead control, no empty screen, no
     new option that does nothing. Something unfinished stays unreachable
     until the piece that completes it: not wired in, or behind the switch
     the project already uses.
   - A feature doesn't have to wait for the last piece to be shown. It can
     appear as soon as it works end to end, while it still lacks breadth,
     as long as what is there is whole: every case it offers works, and a
     case it doesn't cover yet is refused clearly or not offered. This fits
     best when someone is expected to try it early and using it takes an
     explicit opt-in, so nobody meets it by accident. The opt-in is one the
     feature brings (a new command, endpoint or page), one the project
     already has, or one the request asks for: don't add a flag or a
     setting only to hide unfinished work. The spec says at which piece
     the feature appears, to whom, and what it doesn't do yet.
   - Everything that worked before the piece still works the same way:
     existing commands, endpoints, flags, config and links. The exception
     is what the request sets out to change: that changes in one piece,
     whole, and the spec says which.
   - Data written before the piece still reads, and data the piece writes
     is still read by the code that was there before it, since an old
     version may run beside the new one or come back in a rollback. A
     schema or a stored format changes by adding first; the old shape is
     dropped only in a later piece, once nothing reads it.
   - Other clients and callers that are released separately (a
     command-line tool, an app, another service) keep working against the
     piece without being updated.
   For each piece, the spec says in a line what a user and a caller see
   after it ships alone. When that line isn't "nothing new" or an addition
   that works end to end, cut the piece differently.
2. **By dependency.** A piece comes after everything it needs.
3. **The costly call early.** The piece that settles the shape (the schema,
   the interface, the format) comes first, small, so a review can still
   change it cheaply.
4. **A thin path end to end before breadth.** Where it can be done, an early
   piece makes one real case work all the way through, and the later pieces
   widen it. A review of something that works finds more than a review of a
   layer.
5. **Preparation is its own piece.** A refactor or a move that changes no
   behaviour goes ahead of the piece that needs it, so that piece shows only
   what is new.
6. **Tests and docs ride with their piece.** No last piece that adds the
   tests or fixes the docs.
7. **Removal last.** The old way goes once the new one is in and used.
