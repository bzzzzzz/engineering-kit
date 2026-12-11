# Knowledge graph

How to lay out a knowledge base that spans many sources (an organisation, a platform, a fleet of repositories) so a
person or an agent finds what they need in a few reads, whichever way they come in: the layout and how to walk it,
the root and `GRAPH.md`, the rules, trees and layers, a node's index, relations, common trees, the graph's own
documents, and the glossary. Read it before building or reorganising such a knowledge base, or adding a node to
one. A single repository's own docs follow [docs.md](docs.md); the graph links to them and doesn't replace them.

A knowledge graph says what exists, how it is divided from general to concrete, and where its information lives,
with a line on what the reader finds there. How much it holds itself depends on the layer. Near the leaves it is
almost purely an index: a concrete thing has its own home (a repository, a runbook, a team's page) and the graph
only points there. Nearer the root, things are broader and more abstract (an area, a concept, the domain itself),
nothing outside describes them, and the graph is their home, so it holds more context of its own. At every layer
it describes the current state and holds only what has nowhere else to live. It can be entered from several
trees, the systems, the teams, the outside world, and each leads to the right place as surely as the others.

## The layout

Only the root, `GRAPH.md`, the glossary and the pillar are always there. The other trees are examples, added when
the graph needs them.

```
README.md         the root: what the domain is, where its scope ends, the trees, the documents about the whole domain.
GRAPH.md          how this graph is built: its trees, layers, relations, documents, and the rules for keeping it.
glossary.md       every name, alias and id, and the node or document it leads to.
<document>.md     the graph's own documents about the whole domain, named for what they hold.
systems/          the pillar: what exists, by what contains it.

teams/            for example, a tree of the people: organisation, group, team.
neighbours/       for example, a tree of what lies beyond the scope and how we relate to it.
efforts/          for example, a tree of the work in flight that is changing the state.
```

**Everything is reachable from the root.** The root links to every tree and every document at its level; below it,
a reader goes down through each index's `Children` and `Documents`. Every node is reached through at least one tree
and every document through the index beside it. Nothing is found only by searching or only through the glossary.

### Walking it

Agents and people read the graph the same way:

1. **Have a name?** Look it up in the glossary, then open what it leads to.
2. **Have a thing?** Start at the root, pick the tree whose kind matches it (a system, a team, something outside),
   and go down, reading only the indexes on the way.
3. **At the node,** pick a source and leave the graph, open a document, or follow a relation into another tree.

**Every step makes the next one obvious.** At each index the reader can tell from the descriptions alone which link
to follow. A walk where the reader has to guess or backtrack is a gap: add an alias, a relation, a related link, a
layer or a tree. If the repository has an `AGENTS.md` or `CLAUDE.md`, it points at the root rather than repeating
this.

### The root README.md

**The root joins the trees into one context.** Each tree grows from its own kind of thing: systems, teams, outside
parties, concepts. No single concept can be the parent of all of them, and none of them alone makes the context
what it is; it is their combination. The root is where they meet. It isn't a node of any tree and doesn't follow a
node's template. It opens by pointing at `GRAPH.md`, then says what the domain is and where its scope ends, and
lists the trees and the documents about the whole domain:

```markdown
# Media platform

A knowledge graph: an index of what exists here and where its information lives. [GRAPH.md](GRAPH.md) explains how
it is laid out and how to keep it; the [glossary](glossary.md) finds any name, alias or id.

Everything that stores, processes and serves the images and video our products show: the systems, the teams that
run them, and the work changing them.

**In scope:** the media systems, from upload to the CDN, and the teams that run them. **Out of scope, in
[neighbours](neighbours/README.md):** the storage and network the platform runs on, and the products that show the
media.

## Trees
| Tree | What it holds | Start here when |
| --- | --- | --- |
| [Systems](systems/README.md) | Every media system, by what contains it | You have a system or a symptom |
| [Teams](teams/README.md) | The teams of the platform | You have a team or need a contact |
| [Neighbours](neighbours/README.md) | What lies outside, and how we work with it | You have something outside the platform |

## Documents
| Document | What's there |
| --- | --- |
| [data-retention.md](data-retention.md) | How long each kind of media is kept, and why, across all systems |
```

### GRAPH.md

**`GRAPH.md` says what kind of information is here and how it is layered,** so a reader or a maintainer
understands the graph without this document. It holds:

- **The trees:** for each, what it holds and why, its layers top to bottom with what each one is (optional ones
  marked), and its coverage ([Coverage](#coverage)).
- **The pillar:** which tree it is, and why.
- **The relations** this graph uses, each with its inverse: depends on and serves, owns and owned by.
- **The documents:** the kinds the graph keeps of its own, and where each kind sits.
- **The source tags:** the fixed set of tags for what a source link opens, each with what it covers.
- **The parts in other repositories,** if any ([Parts in other repositories](#parts-in-other-repositories)).
- **The rules:** the [Rules](#rules) below, copied so a maintainer doesn't need this base, with the commit they
  were taken from, plus the rules only this graph has.

```markdown
# Graph

How this knowledge graph is laid out and kept. Rules taken from the engineering base at `a1b2c3d`.

## Systems (the pillar)

What runs and the code that runs it, divided by what contains it. Complete: every media system is here, or under
`Unplaced` until someone places it.

| Layer | What it is | Example |
| --- | --- | --- |
| Area | A part of the platform with one purpose | Media |
| Subarea (optional) | A part of a large area | Media delivery |
| Product | A system with users, run as one | Image pipeline |
| Component | A part of a product with its own docs | Resizer |
```

## Rules

These are the rules a graph keeps. `GRAPH.md` copies them, with the commit of this base they were taken from.

1. **Now, not then.** The graph reflects the actual current state. History stays only where it explains the
   present, or lets a reader interpret an older document that can't be updated.
2. **Link, don't copy.** A fact that lives elsewhere is linked with a description. The graph holds a fact only when
   it has nowhere else to live, or when it is one of the few foundational facts an index needs.
3. **An index orients and points.** A node's `README.md` says what the thing is, gives the minimum context to trust
   the path, and links; anything more is a source or a document beside it.
4. **One entry per thing.** Each thing has one node, in one tree, which is the home of its entry in the graph, not
   of all its facts. Other nodes link to it.
5. **Every node is a directory** with a `README.md`, and has exactly one parent in its tree.
6. **Every link carries a description:** what is there and when to go, so a reader can choose without opening it.
7. **Relations on both ends,** each with a line saying what it means there, on the highest node they fully apply
   to.
8. **Everything is reachable from the root** through the trees, `Children` and `Documents`.
9. **`GRAPH.md` defines the shape.** A change to the trees, layers, relations or document kinds changes `GRAPH.md`
   in the same change.
10. **Live data is a link.** Membership, on-call, versions and counts are a command or a dashboard. A snapshot is a
    dated document.
11. **A move keeps its readers.** Moving or renaming a node updates every link to it and adds the old name to its
    aliases. Across repositories, the new place is published before the links are changed.
12. **Links between repositories are full URLs,** in both directions.
13. **A source says what it opens.** Each link out of the graph in a Sources table is followed by a tag for its kind,
    such as `(GH)`, `(Jira)`, `(Doc)` or `(Dashboard)`, so a reader can tell sources apart without opening
    them. Links of one kind in a row share a tag. The tags are a fixed set listed in `GRAPH.md`.

## Trees and layers

A **tree** is one way of dividing the domain into nodes. A **node** is one thing in it: an area, a product, a
component, a team. Every node is a directory with a `README.md` as its index, beside the node's own documents and
its children's directories, so a directory is always a node and a file beside an index is always a document. GitHub
shows a directory's `README.md` when someone browses to it, which is why the index is called that.

```
image-pipeline/
  README.md        the index: what it is, its relations, sources, children and documents.
  request-flow.md  one of the graph's own documents.
  history.md       only if needed: past changes that explain the present or older documents.
  resizer/         a child node.
  uploader/        a child node, with only its README.md.
```

**`GRAPH.md` names each tree's layers.** A tree's own `README.md` is a node's index like any other, whose opening
paragraph links to the tree's section in `GRAPH.md`.

**Prefer siblings of the same kind,** so the reader compares like with like. A mix is fine when making them uniform
would add a layer with no meaning, such as an area with two subareas and one product that fits neither. A layer
marked optional is skipped where a branch is too small to need it.

**A thing shared by several parents sits under the nearest one that contains them all.** A component used by two
products of one area is a child of the area, and each product relates to it.

**A tree stops at the smallest unit that has a home of its own elsewhere.** For systems that is the unit that owns
its docs: a repository, a service in a monorepo with its own docs, a system run from a vendor's manual. Code
documents itself, and the graph doesn't repeat it: no modules, classes, endpoints or configuration keys. For teams
it is the team, whose members are in the directory; for neighbours, the thing we deal with, whose insides are
theirs.

**Owners add trees and layers as they need them.** A new tree goes in its own directory, in the root's table and in
`GRAPH.md`, and follows the same rules as every other.

### The pillar

**One tree is the pillar: the one that follows material reality.** Prefer systems: what runs and the code that
runs it, divided by what contains it. Systems change more slowly than teams and offerings, so addresses in the
pillar last longest. A domain that isn't about software would pick its own lasting reality instead, such as sites
or assets.

**The pillar holds the entry of every system in scope,** and other trees link to it where they have a relation to
it. Being the pillar makes it the home of those entries, not the better way in.

### Coverage

**`GRAPH.md` says what each tree covers.** A tree is **complete** for its kind ("every team of the platform") or
**selective** ("efforts worth knowing about"). In a complete tree, a thing known to exist whose place isn't known
yet sits under an `Unplaced` node at the top, so a reader who doesn't find it elsewhere still finds it, and knows
it is a gap. `Unplaced` exists only while it has children. A selective tree makes no such promise.

### Parts in other repositories

**A branch of a tree can live in another repository,** usually because it was written there before the graph
existed: a subsystem's nodes kept beside its code, say. It stays where it is and is plugged into the graph rather
than copied in.

**`GRAPH.md` lists every such part:** the repository, the path of the part's top node there, and the node it plugs
in under.

```markdown
| Part | Repository | Path | Plugs in under |
| --- | --- | --- | --- |
| Video pipeline | https://example.com/org/video-pipeline | `docs/graph/` | [Media](systems/media/README.md) |
```

**Every link across the border is a full URL** (rule 12): the parent's `Children` row, the part's `Up` line and
relations, and the glossary entries that lead there. The part follows this graph's `GRAPH.md` and links to it
rather than keeping one of its own.

## A node's index

**The index says what the thing is and where to go, with just enough context to trust it.** Beyond the definition
and the links, it holds the few foundational facts without which the node can't be understood: the one mechanism
everything else hangs on, the split that decides which child to open. The test for each: would a reader without it
pick the wrong link, or doubt they are in the right place? If not, it is a link to where the fact lives, or, for a
node with no home outside the graph, a document beside the index.

**Context grows toward the root.** A leaf's index is little more than its definition and its links, since its
source says the rest. An area or the domain has no source of its own, so its index carries more of the picture
(what the parts are for, how they fit together) and its documents carry the rest.

Every index has the same parts, in this order, in every tree. A part with nothing in it is left out.

```markdown
# Image pipeline

Turns every uploaded image into the sizes and formats the products show, within seconds of the upload. Uploads
enter through the uploader and are processed by the resizer; everything after that is served by the CDN.

Aliases: IPP, `image-pipeline` (repository), thumbnailer (old name).
Up: [Media](../README.md).

## Relations
| Relation | Node | What it means here |
| --- | --- | --- |
| Owned by | [Media team](../../../teams/media/README.md) | Builds and runs it; pages for it |
| Depends on | [Object storage API](../../../neighbours/storage-org/object-storage/README.md) | Holds every image; its outages are ours |

## Sources
| Source | What's there | Go there when |
| --- | --- | --- |
| [Repository docs](https://example.com/org/image-pipeline/docs) (GH) | Architecture, configuration, local setup | Changing or debugging it |
| [Runbook](https://example.com/runbooks/ipp) (Wiki) | One entry per alert | Paged |
| `ipp status` | Queue depth, error rate, current version | Need the live state |

## Children
| Node | What it is |
| --- | --- |
| [Uploader](uploader/README.md) | Accepts uploads and queues them |
| [Resizer](resizer/README.md) | Makes every size and format of a queued image |

## Related
- [Video pipeline](https://example.com/org/video-pipeline/blob/main/docs/graph/README.md): often confused with it;
  handles video only.

## Documents
| Document | What's there |
| --- | --- |
| [request-flow.md](request-flow.md) | An upload's path through the uploader, the resizer, storage and the CDN |
| [history.md](history.md) | The rename from thumbnailer, and the move off the old storage |
```

**Aliases** are one line, separated by commas, with identifiers in backticks and a note in brackets where the kind
isn't obvious. They hold what people search with: acronyms, old names, repository and service names, ids, alert
names, error strings worth knowing. An identifier goes on the most specific node it names: `ipp-resizer` on the
resizer, not the pipeline.

**`Related`** holds links that are neither parent, child nor a named relation, one line each saying why. It is
written on the node that needs it and need not be returned.

**Keep an index as short as it can be while every next step stays obvious.** A long one is usually holding content
that belongs in a child, a source or a document; a node with many children may be long and still right.

## Relations

**Nodes are joined by named relations:** a team *owns* a product, a product *depends on* a neighbour's API, a
product *serves* a customer, an effort *changes* a system. Each is written on both nodes, in the index's
`Relations` table, with a line saying what it means there, so a reader can walk it from either end.

**A relation sits on the highest node it fully applies to,** and holds for everything below it. A team that runs a
whole area relates to the area, not to each product in it; a reader at a product with no such relation looks `Up`.

The other end of the example above, the team's index. A team is a node like any other: what it is, and links to
where its charter, channel and on-call live.

```markdown
# Media team

Builds and runs the image and video systems, and pages for them.

Aliases: media-eng, team 412.
Up: [Teams](../README.md).

## Relations
| Relation | Node | What it means here |
| --- | --- | --- |
| Owns | [Image pipeline](../../systems/media/image-pipeline/README.md) | Processes every upload; the team's main system |
| Owns | [Media CDN](../../systems/media/cdn/README.md) | Configuration only; the network is a vendor's |

## Sources
| Source | What's there | Go there when |
| --- | --- | --- |
| [Charter](https://example.com/teams/media) (Doc) | What the team is for, its members, how to request work | Need something from the team |
| [On-call](https://example.com/oncall/media) (On-call) | Who is on call now, how to page | Something is broken now |
```

## Common trees

Trees a graph often grows besides the pillar. They are examples, added only when someone needs them.

### Neighbours

**The graph covers its own scope, and its nodes relate to what lies beyond it:** a dependency they rely on
(another organisation's storage API), a main customer or a dependent project, a partner, a stakeholder, or a part
of the area carved out to another organisation. These are expected, not a leak.

**What lies beyond is a tree of its own,** shaped like the outside world as we see it (organisation, team, system).
A neighbour's node says what it is, who owns it and how we work with them, and links to the best entry to its own
knowledge: its node in another knowledge graph if it has one, otherwise its docs, its team's page, the agreement,
the channel. Its facts stay there. Relations to a neighbour are written on both ends, since both nodes are in the
graph:

```markdown
| Serves | [Image pipeline](../../../systems/media/image-pipeline/README.md) | Holds every image it makes |
```

### Efforts

**The graph follows the actual state, not the plan.** A project, a migration or any other effort that is changing
the state doesn't change the graph ahead of time. Each node is updated when its own state actually changes: a
system that has moved is described as moved, one that hasn't yet as it is.

**Work in flight worth knowing about can be a node in an `efforts` tree.** Its index says what it changes, from
what to what, and who drives it, and links to its tracker and design for its plan and progress. It is related to
the nodes it changes (`Changes` on the effort, `Being changed by` on the node), so a reader at a system learns that
it is changing and where to read how. When the effort is done or dropped, its node and relations are removed.

## The graph's own documents

**The graph keeps a document of its own only when nothing outside it is a better home.** It is named for what it
holds and sits beside the index of the node it is about: the lowest node that covers everything it touches, or the
root when it is about the whole domain. The reasons to keep one:

- **A solution spanning several codebases.** How a request flows through three services, or a fix that touches
  every consumer. No one repository owns it.
- **An abstract concept.** A term, a model or a policy that several nodes share, such as "data retention".
- **The state of the ecosystem.** A dated snapshot no live source gives: what runs where, an inventory, versions
  across the fleet. Its first line says what date it describes, and it is updated or deleted when it goes stale.
- **An overview** of a node that has no home outside the graph, such as an area or the whole domain. A node with a
  repository is described there, not here.
- **History**, below.

When a better home appears (a repository takes ownership, a runbook is written), the content moves there and the
graph keeps the link.

### History

**What happened leaves a change to the graph, not a record of itself.** A project that landed, an incident that
taught a failure mode, a reorganisation: each changes the nodes, sources and relations it touched, and most leave
nothing else.

**A history document keeps the few events still needed,** usually as `history.md`: dated entries, one line each,
with a link to the postmortem, the design or the announcement. An entry stays only when it explains why the node
is the way it is now, or lets a reader interpret an older document, ticket or postmortem that describes it
differently and can't be updated: a change of owner, a foundational definition that changed (and what it was
before), a split, a merge or a rename, an incident or a migration that shaped it. Most nodes have none. An entry
that no longer helps with either is deleted.

```markdown
# Image pipeline: history

- 2026-03: Renamed from thumbnailer; older tickets and dashboards use the old name. [Announcement](...)
- 2025-11: Moved from the old file store to the object storage API, after [the data-loss incident](...).
```

## Glossary

`glossary.md` at the root answers "I have a name, where is it?" in one read. Its inputs are every node's title and
`Aliases` line and every `Documents` row; it is kept by hand or generated from them. A part in another repository
contributes its top node and its key terms, with full URLs. A term that names two things gets an entry for each,
told apart in brackets by the node it belongs to:

```markdown
| Term | Means | Leads to |
| --- | --- | --- |
| data retention | How long each kind of media is kept | [data-retention.md](data-retention.md) |
| IPP | Image pipeline | [systems/media/image-pipeline](systems/media/image-pipeline/README.md) |
| resizer (image pipeline) | Makes every size and format of an image | [systems/media/image-pipeline/resizer](systems/media/image-pipeline/resizer/README.md) |
| resizer (video pipeline) | Makes every resolution of a video | [video-pipeline: resizer](https://example.com/org/video-pipeline/blob/main/docs/graph/resizer/README.md) |
| thumbnailer | Old name of the image pipeline | [systems/media/image-pipeline](systems/media/image-pipeline/README.md) |
```
