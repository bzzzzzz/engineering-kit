---
name: write-a-document
description: >-
  Use when the user runs /write-a-document, or asks to write or rewrite a
  document, a page or an entry that others will read later: "write a doc
  about X", "document how Y works", "write this up for the team", "turn
  these notes into a page", "rewrite this doc so people can follow it".
  Follows engineering/writing.md: settles the purpose and the readers and
  confirms them with the owner, collects the information the document
  rests on, asks for everything still missing in one round, then shows a
  rough outline (the main points and the structure, in fragments) and
  writes the full text only once the owner agrees to it. Not for a message,
  a reply or a pull request description (/write-like-human), and not for a
  brief, a design, a spec or a plan, which have skills of their own.
argument-hint: "<what the document is about, who it is for, and the sources> [path]"
user-invocable: true
---

# Write a document

$ARGUMENTS

A document goes wrong before its first sentence: written for a reader nobody named, toward a purpose nobody stated,
or on facts that were half known. This skill settles those with the owner first, agrees the flow on a rough
outline, and only then writes.

Read `${CLAUDE_PLUGIN_ROOT}/engineering/writing.md` in full first, every time. It is the guide: the purposes, the
readers, the order of a piece, the methods of explaining. This skill is the procedure and repeats none of it, and
the document follows it in every part. Read also:

- `${CLAUDE_PLUGIN_ROOT}/engineering/information.md` for where the document goes and what an entry in a place adds;
- `${CLAUDE_PLUGIN_ROOT}/engineering/discretion.md` for where to look before asking, and how to ask;
- `${CLAUDE_PLUGIN_ROOT}/skills/write-like-human/SKILL.md` for how the sentences sound;
- the rules of the place the document goes into, where it has them: a repository's docs follow
  `${CLAUDE_PLUGIN_ROOT}/engineering/docs.md` and the repository's own layout.

Keep the user posted with one short line at each move.

## Which skill

- **This one** for a document, a page or an entry that explains, instructs, teaches, lists or records something
  for readers who come to it later.
- **`/write-like-human`** for a message, a reply, an email, an announcement or a pull request description.
- **`/design-brief`, `/design`, `/design-architecture`, `/plan-solution`, `/plan-work`** for the documents written
  before code. Each has its own shape and procedure.
- **`/docs-layout`** when the question is how a repository's docs are arranged, not one document.

Say which in one line. If it is another skill's, name it and stop.

## Rules

- **Nothing is written in full before the owner agrees to the outline.** Not a first section, not a draft "to react
  to". The order below is the skill.
- **The purpose and the readers are confirmed, never assumed.** Also when you are sure: you say them back in a
  sentence each and the owner says yes.
- **A fact has a source,** as discretion.md says: something read or run, or the owner. What is missing is looked
  for, then asked for, and never filled in.
- **One round of questions.** Everything you need from the owner is asked together, after you have looked.
- **The owner commits.** Leave the document uncommitted unless asked.

## 1. Purpose and readers

1. From the request, what came with it and the place the document goes into, work out, in a sentence each: what a
   reader should be able to do or know after reading it, and who that reader is. Pick the purpose from the table
   in writing.md's "Purpose and readers come first".
2. Note what is still open: a purpose that could be two (a lesson or a reference?), readers who know very
   different amounts, a request that mixes purposes and needs more than one piece.
3. Work out where it goes, by information.md and the place's own rules, and whether a piece on this already
   exists there. One that does is changed, not doubled.

Don't ask yet. These go to the owner in step 3, with everything else.

## 2. Collect

1. Pick the method of explaining from writing.md's table, by the subject and the purpose.
2. List what that method and that purpose need: every part and what it does, every step and its check, the
   cause, the options a choice was made between, the terms the readers won't know, the context the piece can't be
   understood without.
3. Fill the list from the sources, closest first: the conversation and what the owner gave, the repository and
   its docs, the place the document goes into and its neighbours, the tools of the session, the web. Read the
   thing itself where you can: run the command, open the code, follow the procedure.
4. Mark each item as known, with its source, or missing. Mark as missing also what you only half know, and what
   two sources say differently.

## 3. Confirm and ask, in one message

One message, short, numbered so the owner can answer by number, that stands on its own as discretion.md's "Asking"
says:

1. **The purpose,** in one sentence, with its kind from the table. Where it could be two, both, with your
   recommendation first.
2. **The readers,** in one sentence: who they are and what they already know.
3. **Where it goes,** and what it replaces or links to, when that isn't obvious.
4. **What you have:** the sources you used, in a line or two, so the owner can name one you missed.
5. **What is missing,** each item explicitly: what it is, where you looked, and what the document can't say
   without it. Nothing is held back for a later round, and nothing a source could settle is in the list.

Then wait. An item the owner can't answer either is left out of the document or written as unknown, as the owner
chooses. It is never guessed.

When nothing is missing and the purpose and readers have one reading, this message is the two sentences and a
"yes?", sent together with the outline of step 4.

## 4. The outline

Before the full text, show the document in brief, in the conversation: its main points and its structure, rough
on purpose. The owner has the context and the details, so the outline doesn't retell them. It shows the flow and
what each part will claim, which is what has to be agreed before the sentences are worth writing.

It holds:

- **The opening answer,** written out or nearly: the one or two sentences a reader who stops there leaves with.
- **The method,** named in a few words: "taken apart by component", "in order, five steps".
- **Every heading, in order,** each with its point in a fragment or a few bullets. A section whose content is
  obvious from its heading is the heading alone.
- **What goes last** and what is left out, a line each, where the owner might expect it elsewhere.
- **Anything you decided on the way** that the owner could overturn: a term chosen, a part merged, a link in place
  of a retelling.

How rough: lists, incomplete sentences, arrows, "(the three failure cases)" in place of the three cases. No
finished paragraphs apart from the opening, no details the owner already knows, nothing polished. It reads in a
minute or two, whatever the size of the document, and a one-page document gets a few lines.

Then wait for the owner's yes. Apply each remark to the outline and show what changed, until the flow and the
main points are agreed. A remark that changes the purpose or the readers goes back to step 1.

## 5. Write

1. Write the full document to the agreed outline, by writing.md throughout, with the sentences as
   write-like-human says and in the form of the place it goes into.
2. Where writing shows the outline was wrong, such as a part that doesn't hold together or a fact that turns out
   missing, stop and say so. Don't quietly write something else.
3. Do writing.md's last read, as the reader the owner confirmed: at each term, each link, each paragraph.

## 6. Hand off

Report the path, what differs from the outline and why, and anything left as unknown. Then stop for the owner's
review. Each remark is applied through the whole document: a changed term is carried everywhere it appears.
