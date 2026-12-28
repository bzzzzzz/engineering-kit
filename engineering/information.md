# Information

Where a piece of information goes and how it is written: the two kinds of information and how to tell them apart,
the designs and goals that fall between them, where each kind is kept, how the lasting kind sits beside the thing
it describes, in a library or in an index, how a place is shaped, what an entry in it adds to
[writing.md](writing.md), and how one is changed. Read it before writing something down for later, and whenever
it's unclear whether or where to write it.

It applies to any subject and any store. A kind of document that has rules of its own follows those where the two
differ, as a repository's docs follow [docs.md](docs.md) and the documents written before code follow
[documents/](documents/README.md).

## Two kinds of information

**Working information says what is to happen.** It describes a change to the world that is wanted or under way: a
task, a plan, a checklist being ticked, a timeline, an open question, a reminder, a status. It exists to be acted
on, and acting on it uses it up. Once the task is done or dropped, its definition tells nobody anything about the
world. Its end is known from the start: it ends when the work does.

**Standing information says how things are.** It describes the world as it is: what a thing is, how a process
that makes something runs, who owns what, why a choice was made, what a contract says. Reading it doesn't use it
up, and it is as true for the hundredth reader as for the first. It ends only when the world changes, and nobody
knows when that will be. Where a date is known, such as a process to be replaced next spring, it holds in full
until that day.

**The test:** will this still be true and useful after someone has acted on it? If acting on it finishes it, it
is working information. If it stays true however many times it is used, it is standing information.

| Working | Standing |
| --- | --- |
| "Move the workshop to the new building by June" | "The workshop is in the old building, second floor" |
| The steps of the move, with who does each | How a new machine is set up, every time |
| "Ask the supplier whether they deliver on Saturdays" | "The supplier delivers Monday to Friday" |
| This week's order, ticked off as it is packed | The packing checklist every order follows |
| "Add sign-in through a provider", with its design and its pieces | How sign-in works, and why sessions are kept on the server |
| The steps of this release, ticked as they are done | How a release is made |
| "Move the service to the new database by the end of the quarter" | Which database the service uses today |

1. **Most pieces of writing hold both, and that is fine.** A plan for a change says what will be done, which is
   working, and often explains how things are today, which is standing. The plan keeps as much of that
   explanation as its reader needs to follow it without opening anything else. What matters is that the standing
   part doesn't live only there: what a reader would look for once the plan is spent is also written where
   standing information lives, and the plan links to it for the detail.
2. **Work turns into a change of the standing information.** When the workshop has moved, the plan is spent, and
   the description of where the workshop is gets rewritten. What the work found out or decided that holds
   afterwards is written there too. Nothing else of the plan needs to last.
3. **A procedure is standing; one run of it is working.** The checklist every order follows is kept with the
   process, and the copy ticked for this week's order belongs to that order. How a release is made is kept with
   the code, and the steps of this release belong to the release.
4. **What happened is neither.** A record of events is what working information leaves behind, and the system
   that tracked the work keeps it ([below](#working-information)). It is written into standing information only
   where it explains why things are the way they are.

### The second question: how it is used

The two kinds differ in two ways at once, and the ways can come apart. One is **what it describes:** how things
are, or how they are meant to become. The other is **how it is used:** acted on once and used up, or consulted
again and again by many readers.

| | Used up by acting on it | Consulted again and again |
| --- | --- | --- |
| **How things are** | A data point: a measurement, a count, a report, an answer to a question, each of one moment | Standing information |
| **How things are meant to become** | Working information | Intent: a design, a goal, a roadmap, a strategy |

**Intent** is the in-between case. The design of a new thing, or a large piece of work that isn't specific enough
to do and ties many smaller ones together, describes something that isn't true yet, and so it ends like working
information. But nobody uses it up: every task under it reads it, for months, and it has to be found, trusted and
kept right in the meantime, like standing information.

**Where it is kept follows how it is used. How it is written follows what it describes.**

1. **Intent is kept and written like standing information while it holds.** It is an entry with a place, an
   opening and links, and it is corrected when the intention changes. The work under it links to it and doesn't
   retell it.
2. **It says that it is meant and not yet so.** It sits apart from the description of today, in an entry or a
   section of its own, so no reader takes the plan for the present.
3. **It may live beside the standing information of the thing it is about,** when that makes it easier to work
   with, or with the work it guides. Use judgement: a design that many will read for a long time belongs near
   the thing, and one that serves a single task belongs on the task.
4. **It ends when the work does.** What has become true is written into the standing information as the present.
   The rest, such as the alternatives weighed, the order of the work and the migration, goes. An intent that is
   dropped goes too.
5. **A data point says its moment and what was looked at.** It claims only how things were then, so it never
   goes stale, and it never stands in for the present: "forty orders a week in March", not "forty orders a week".
6. **A single data point stays with the work that asked for it.** What it shows that will stay true is written
   into the standing information as a fact, with the data point as where it came from.
7. **Data points that are collected over time are a library.** A log of measurements or a set of reports is
   kept together, each item with its date, and what is standing is the description of the collection: what is
   measured, how, and how to read it.

This file is about all of these, and mostly about standing information.

## Working information

**It goes where work is tracked, on the item it belongs to:** a task tracker, a to-do list, a checklist, a
schedule or a planning document.

1. **Every piece has an item, a state and an end.** A plan with nothing that says whether it is still wanted goes
   stale and still reads as true.
2. **One tracking place per kind of work,** known to everyone who does that work. Status in two places is two
   statuses.
3. **It stays out of the standing information.** No progress, no "to be done", no open question and no "coming
   soon" in the description of a thing. The description says how the thing is now, and the tracker says what is
   meant to change. A design or a goal may sit beside the description, marked as intent
   ([above](#the-second-question-how-it-is-used)).
4. **The pointer goes from the work to the thing,** so an item links to the descriptions it relies on and will
   change. The description doesn't name the item: it would point at something that is about to end.
5. **The tracker keeps the history.** Systems that track work usually keep what is finished, with its dates and
   its discussion, and can find it again. That is where a series of events is reconstructed from when someone
   needs it, so nothing is copied out of a finished item to preserve it.
6. **When it ends, hand over what lasts.** Before an item is closed, what it changed in the world is corrected
   in the standing information, and what it learned that the next piece of work would otherwise have to dig for
   is written there too.

## Standing information

### What is worth writing down

1. **Somebody will look for it,** in days or in years, and expect to find it.
2. **It was decided or observed.** It comes from whoever owns the thing, from something read, or from something
   seen to happen. A guess is left out, or written as a guess.
3. **The thing doesn't already say it.** What can be read off the thing itself, or follows from other entries,
   needs no entry.
4. **What was dug for is a good sign.** A fact found only by searching or by trial and error, an approach dropped
   because of something nobody knew, and a correction that holds beyond this piece of work are usually worth an
   entry.
5. **When unsure, leave it out.** A gap shows itself again and can be filled then. A wrong or needless entry
   costs every reader after it.

### As close to the thing as it can be

**Standing information lives as close as possible to what it describes.** That is where a reader looks first,
where a search for the thing finds it, and where whoever changes the thing sees what they are making untrue.
There are three arrangements, by where the thing itself is.

1. **With the thing, in its own home.** A thing kept by itself carries its own description: a codebase and the
   docs in its repository, a product and its manual, a machine and the folder that came with it. Everything
   about the thing is there, and other places point at it.
2. **In a library.** Many things are kept together, and each item's description lives beside the item: a
   collection of recipes, an archive of contracts each with its notes, a set of procedures. The library adds
   what is true of the collection: what belongs in it, how it is arranged, how items are named.
3. **In an index.** The things are somewhere else, and the index says what exists, describes each thing and
   points at where it is. A thing that carries its own description is described briefly, and the rest stays
   with it. A thing that can't carry one, such as a company truck that is out on the road, has all of its
   documents in the index: its entry holds the maintenance record and the manual, and says where the truck is.

**In practice one place is all three at once.** A knowledge base may fully describe one thing, hold a library of
others, index things kept elsewhere, and index other indexes. That is fine. The arrangement is chosen for each
thing, by asking where the thing itself is:

| Where the thing is | What its entry does |
| --- | --- |
| Here: the entry is the thing, or sits beside it | Holds everything worth keeping about it |
| Elsewhere, with a description of its own | Says what it is in a line or two, and points there |
| Elsewhere, and it can't carry a description, or doesn't yet | Says where the thing is, and holds everything worth keeping about it |
| Nowhere: an area, a concept, a rule that several things share | Holds it. This entry is its home |

With this settled for each entry, a reader crosses from an index into a library or into a thing's own home
without noticing a border: every entry either tells them what they came for or tells them where it is.

### Pointing

1. **An index entry says what the thing is, the other names it goes by, and where it is,** with enough context
   for the reader to know they have the right thing.
2. **Every link says what is there and when to go,** so a reader can choose without opening it. Where links of
   several kinds sit together, each says what it opens: a document, a folder, a dashboard, a command.
3. **It holds the few facts without which the reader would pick the wrong link:** the one mechanism everything
   hangs on, the split that decides which way to go. The rest stays with the thing.
4. **It never holds part of what lives elsewhere.** Half a description reads as the whole.
5. **An entry that both points and holds keeps the two apart,** so a reader can tell what is kept here and what
   is a pointer.
6. **When the thing gains a description of its own,** what the entry held moves there and the entry keeps the
   link.

### Which entry

1. **One entry per thing,** placed by what it mainly is. What else it touches is a link.
2. **Information goes on the lowest entry that covers everything it touches.** A fact about one item goes on
   that item, and a fact about three items of one area on the area.
3. **When that entry can't hold it,** it goes to the documentation those things share. When they share none,
   that is a sign such a place may be worth creating. Otherwise it goes one step up, to the part that is more
   global or more generic.
4. **Broad entries hold more than narrow ones.** A concrete thing usually has a home, so its entry in a shared
   place is mostly pointers. An area or the whole domain is described nowhere else, so its entry carries the
   picture: what the parts are for and how they fit.
5. **Search before adding,** by the thing's name and by the other names people use for it. When an entry is
   there already, add to it.
6. **Do as the neighbours do:** how they are named, how long they are, what they fill in, which language they
   are in. A place's own rules, where it states them, come first.
7. **No place fits:** ask whoever owns the place, with the spot you would pick.

### One home per fact

1. **A fact has one home, and other places link to it.** That is the aim, held without strictness.
2. **A small, stable fact may be repeated** where the reader needs it to follow the sentence: a name, a one-line
   definition, a number. What is longer than a line or two, or changes often, is linked.
3. **A copy made on purpose says where it was taken from,** so it can be brought up to date.
4. **Lists that repeat what other entries say,** such as the items under an entry, the other end of a relation
   or a glossary, may be kept by hand. Whoever adds an entry updates them in the same change.
5. **A value that changes by itself,** such as who is on duty, a count or a version, is a link or a command. A
   copy of it is a snapshot and says its date.

## The shape of a place

1. **Everything is reachable from the top,** by going down through entries that list what is below them.
2. **Every step makes the next one obvious.** From the descriptions alone a reader can tell which way to go.
   Where they have to guess or go back, a name, a link or a description is missing.
3. **Divide from general to concrete,** by one idea at each level, so the entries side by side are of one kind.
   A mix is fine where making them uniform would add a level that means nothing.
4. **Divide by what lasts.** What a thing is changes more slowly than who owns it or which piece of work touches
   it, so a place divided the first way keeps its addresses longest. The other divisions are links.
5. **A division needs enough in it.** One or two things don't make a category.
6. **Entries of one kind say the same things in the same order,** and leave out a part that has nothing in it.
7. **Names are the ones people search with.** Other names for the same thing are listed on its entry: short
   forms, old names, identifiers. A name that means two things says which.
8. **Named links between entries say what they mean:** owns, depends on, made for. They sit on the highest
   entry they fully apply to, and hold for everything below it.

## Writing an entry

How a piece is written, from its purpose and readers to its order, is in [writing.md](writing.md). An entry in a
place that others read adds these:

1. **It opens with what it holds,** in a sentence or two, and when to read it where that isn't plain. What it
   doesn't hold, and where that lives, is added only when a reader could expect it here.
2. **It doesn't retell what is above it.** The entries above describe the field and the surroundings. Where the
   reader needs that, a link to it is enough.
3. **It describes the present,** stated as fact. How it came to be so is left out unless it explains the
   present, or helps a reader understand older material that says otherwise.
4. **Points that others may refer to are numbered** and open with a bold lead, and section names stay stable,
   since others link to them.
5. **A long entry is often holding what belongs elsewhere:** in an entry below it, in another home or in an
   entry of its own.

## Changing what is there

1. **Rewrite in place.** The entry says what is true now, and the store's own history keeps what it said before.
2. **A change updates what it makes untrue,** in the same change: the entry, the lists that name it, the links
   that lead to it.
3. **Fix a stale statement where you find it.** A note that another entry is wrong makes two wrong entries.
4. **A replacement says what it replaces,** where the old entry has to stay, so a reader who lands on the old
   one is led to the new.
5. **A move keeps its readers.** Moving or renaming an entry updates the links to it, and the old name stays on
   it as another name.
6. **Change only what the fact changes.** What others wrote stays, unless it is what you were asked to correct.
7. **Say what you wrote and where,** to whoever owns the place.
