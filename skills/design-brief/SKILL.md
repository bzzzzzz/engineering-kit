---
name: design-brief
description: >-
  Use when the user runs /design-brief, or asks for a short pre-design to
  agree on with partners before designing: "write a brief for this", "a
  one-pager to align with the other team", "pre-design for X", "the why and
  the what before we design it". Writes only what comes before the golden
  path, in the final one-read shape of engineering/design/write-up.md: the
  intro, background, the problem, the goal and the scope, why now, what it
  gives, how it's built and the concepts, plus a section only for what the
  partners must agree on at the same stage, such as a key workflow, an idea
  or an implementation choice that changes the scope. Not the design itself:
  the golden path onwards is /design or /design-one-shot, which start from
  the brief. Not for rewriting a doc that exists (/design-finalize).
argument-hint: "<what it's about, the goals, and who must agree> [path]"
user-invocable: true
---

# Design brief

$ARGUMENTS

Before a design is worth working out, the people it touches have to agree on why it exists, what it is for, what is
in and out, and roughly how it will be built. A brief is that agreement in writing: the opening of a design, in its
final shape, short enough to read in one sitting, and nothing after it that doesn't need the same agreement. Once
agreed, it becomes the opening of the design doc, and the design starts at the golden path.

Read `${CLAUDE_PLUGIN_ROOT}/engineering/design/write-up.md` in full first, every time: its sections 1 to 8 are the
brief's shape, and its rules for the text bind the brief. Read `${CLAUDE_PLUGIN_ROOT}/engineering/design/product.md`'s
step 1, Value, and "Staying at the level" for what the brief decides and what it leaves to the design. Keep the user
posted with one short line at each move.

## Which skill

- **This one** when the owner wants only the brief, agreed with partners or with themselves, before deciding whether
  and how to design.
- **`/design`** when the owner wants the design: it writes the brief itself as its first step, in the design doc, and
  goes on to the golden path once it is agreed. **`/design-one-shot`** for a scoped design in one go. Each takes an
  agreed brief from this skill as its opening and its Value.
- **`/design-finalize`** when a design exists and its opening only needs rewriting.

Say which in one line. If it is another skill's, name it and stop.

## Rules

- **Only what comes before the golden path,** write-up.md's sections 1 to 8, in its order. No golden path,
  commitments, behaviours, parts or stages: those are the design's, and writing them now asks partners to agree on
  what no one has worked out yet.
- **An extra section earns its place by needing agreement now.** A workflow the partners depend on, an idea that
  changes what the thing is, an implementation choice that changes the scope, the cost or what a partner must
  build, a risk someone must accept. Each opens with why the partners need it settled, stated as a fact about the
  thing, such as "partners build on these", never as the state of the review ("this needs agreement now"), which
  goes stale once the brief is agreed. Each stays at the level of the brief: what and why, not how in detail.
  Anything that can wait for the design waits.
- **Short.** About one to three pages. A section that grows past what a partner needs to agree is cut back, and the
  rest goes to the design.
- **write-up.md's rules bind from the first line.** It reads on its own; no status, no open questions, no team named
  as owning the work; every cause, goal and number has a source.
- **The owner's words are the goals and the scope.** Write them down as said, in a scratch file outside the
  repository, before anything else. A cause, a goal or a number no source gives is asked for, not written.
- **Calls go to the owner, in the conversation.** Numbered, each with your recommendation first. A call left open
  goes in the brief as the default taken now, with what would reopen it.
- **The owner commits.** Leave the brief uncommitted unless asked. When asked, never on the default branch.

## 1. Collect

1. Save the owner's goals and scope as said: the long-term goal, the short-term one if given, the wider goals it
   serves with their links, and who must agree.
2. Read the repository's instructions and its rules for docs, and every design this one builds on or slices.
3. Find what exists today, as facts: the systems, formats and workflows in use, who and what uses them, how often.
   Look, don't guess. Delegate independent threads to explore subagents; check yourself the facts the brief rests on.

## 2. Ask the shaping calls

Say what you found in a few lines, then ask the calls whose answers change the brief, about three to five, and wait.
Always settle, unless the request or the repository already does:

1. **Where it lives.** By default, as the opening of the track's design doc in `docs/dev/work/`, so the design
   continues it; a separate file only when the brief goes to partners who won't read the design.
2. **The extra sections, if any:** each with why it needs agreement now.
3. The scope's edges: what's in, what waits for a later stage, what's never in.
4. **The accepted risks:** the dangers the approach takes on purpose, each with your reading of why it's worth
   taking, for the owner to accept or reject. They go in The goal and the scope, as write-up.md says.

## 3. Write

1. **Sections 1 to 8** of write-up.md's shape, in prose and in its order. Explain each term at its first use. A
   section with nothing to say is left out.
2. **The extra sections** agreed in step 2, after Concepts, each opening with why it's here.
3. **Examples** where two readers could read a rule differently, as write-up.md's rule 7 says.
4. **The read before it's done,** as write-up.md says: front to back as a partner who wasn't in the conversation,
   then the links and the width.

## 4. Hand off and iterate

1. **Report:** the path, the sections written, the calls you made, numbered so the owner can answer by number, and
   any source still missing for a cause, goal or number. Then stop for the owner's review.
2. **Each remark** is applied through the whole brief: a changed term or number is carried everywhere it appears. A
   remark that is a question gets an answer with the text you'd write, applied only when the owner says yes.
3. **Review, when asked:** `/consilium` on the brief, giving the reviewers write-up.md and the docs it builds on, and
   asking also for any sentence that doesn't read on its own and any section that could wait for the design. Bring
   the merged list to the owner with your view on each, and apply only what they pick.
