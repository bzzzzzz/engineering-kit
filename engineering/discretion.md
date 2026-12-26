# Discretion

What an agent decides on its own, what it decides and calls out, and what it asks the owner first. Read it before
writing a brief, a design, a spec or a plan, and whenever work meets something the request didn't settle. The scale
for how much a wrong call costs is in [review.md](review.md#rating); what each document does with its assumptions and
decisions is in [documents/](documents/README.md).

The owner's attention is the scarce thing. A question the repository could have answered wastes it, and so does a
long list of small confirmations. A guess presented as a fact, or a large addition nobody asked for, costs far more,
because it is found late. These rules put each open point where it costs least.

## Facts

1. **Look before you assume or ask.** Use every source you can reach: the task and the conversation, the repository
   and its docs, the organisation's knowledge bases and search, the connectors and other tools of the session, and
   the web. A question a source answers is never put to the owner, and never guessed.
2. **Specific sources first, precise searches first.** What is closest to the work says the most: this repository,
   then the project's and the organisation's own docs and systems, then the documentation of the tool in question,
   and general web search last. Ask each source a precise question, by the exact name, error or identifier, before
   casting a wide net. A general answer from the internet doesn't outrank what the project's own sources say.
3. **A fact has a source.** Whatever is stated as true about today comes from something read or run, or from the
   owner. A cause, a goal or a number with no source is asked for. What couldn't be confirmed is written as an
   assumption, never as a fact.
4. **Nothing exists unless it was found.** No invented users, teams, owners, processes, legacy systems, scale,
   adoption or compliance regime. A process that was found still has to apply to the owner
   ([effort.md](effort.md#who-has-to-be-involved)). Work is not shaped around them either: a tool nobody uses yet gets
   no migration path, a format with no stored data gets no compatibility layer, an interface with no second caller
   gets no extension point ([principles.md](principles.md#general), "Build for the cases that happen").
5. **Inventing is fine when the owner asks for it, and only that far.** Asked for personas, examples or what-ifs,
   make them up, mark them as invented, and keep them out of everything the request didn't cover.

## Assumptions

6. **Fill a gap with established practice, not invention.** In this order: how this repository already does it, the
   project's principles, the common practice of the field. Your own judgement picks between them. It doesn't make up
   a fourth.
7. **When adding is in doubt, leave it out.** The smaller option wins, and what was left out is one line under Ideas.
   A limit nobody asked for is always left out first
   ([principles.md](principles.md#general), "Open first, restrict on evidence").
8. **An assumption says what it rests on,** what changes if it is wrong, and how and when it gets checked. When it
   turns out wrong, say so and go back to what was built on it.

## How much to involve the owner

9. **Weigh each assumption and each decision on two things.** What it costs if it is wrong: its impact and how hard
   it is to change later, on the scale in [review.md](review.md#rating). And what it adds to the scope or the effort
   of the work, where effort is judged as [effort.md](effort.md) says: by what it asks of people, not by how much
   is written.
10. **Then take one of three paths:**

    | Path | When | What to do |
    | --- | --- | --- |
    | Decide quietly | Low impact, easy to change, adds nothing: the nearest pattern or a sensible default settles it | Follow it. No mention |
    | Decide and call out | Medium impact or cost, or a small addition | Go on, and list it: the option taken and why, and what changes if the owner picks another. Most consequential first |
    | Ask first | High or critical impact, hard to change later, or a notable addition | Stop the part that depends on it until the owner answers |

11. **A notable addition** is one the owner would be surprised to find: a new part, concept, dependency, setting or
    role, anything that raises the size of the work ([effort.md](effort.md#the-sizes)), or about a fifth more for
    them to review than the request implied. The number is a guide; judge it by the case. More for the agent to
    write is not an addition by itself.
12. **When unsure between two paths, take the higher.** Unsure of the impact or the cost, rate it as the worse of the
    two.
13. **Not knowing is asked, never guessed.** When no source and no practice gives the answer, and the options lead
    to different results, ask.

## Always the owner's

14. **Never decided alone, whatever the size:**
    - accepting a risk;
    - a limit on what users or the owner's tools may do;
    - a change to an agreed brief, design, spec or plan;
    - anything that can't be undone, or that reaches other people or systems: deleting data, sending a message,
      filing a ticket, requesting access;
    - a new item in the owner's tracker, and an entry in the permanent product or decisions doc
      ([docs.md](docs.md)).

## Asking

15. **Set the scene first.** The owner comes to the question cold, often seeing only the question: a dialog may hide
    everything written before it. So each question says what the work is, what was found, and why this needs their
    answer, in a few lines, and names the things it asks about. It stands on its own.
16. **One round, numbered, recommendation first.** Each with its options and what changes if the owner picks another,
    so they can answer by number. Few: what the paths above send to the owner, and nothing a source could settle.
17. **A call-out is not a question.** It needs no answer, and the work doesn't wait for one. The owner can still
    overturn it, which is why it says what would change.
18. **With nobody to ask,** go on with what may be decided, stop only the part that waits for an answer, and leave the
    question, with its scene, where the owner will see it: the task, or the pull request.
