# engineering-kit

How I build software, packaged as a plugin for Claude Code and GitHub Copilot CLI: an engineering knowledge base,
the skills that apply it, and a rule that tells every session to consult it.

## What's in it

- **[engineering/](engineering/README.md):** the knowledge base. The principles every project follows, the
  preferred stack, how to write Rust and TypeScript, how to design a product, a user interface, a command-line
  tool and an HTTP API, and how a repository keeps its docs. Its README indexes the files.
- **[skills/](skills/):** one folder per skill.

  | Skill | What it does |
  | --- | --- |
  | `design` | Works out a product, a feature area or a new surface before building it: a brief agreed first, then one step at a time, ending with what the system must hold |
  | `design-one-shot` | Agrees a brief, then drafts the rest of a small project's product or technical design in one go and shapes it by the owner's remarks |
  | `design-brief` | Writes a brief to agree on before designing: what, why, the scope, the approach, the assumptions and risks |
  | `collaborator` | Looks at a design with a fresh view through the eyes of the people it touches (users, operators, managers, stakeholders), shows where the owner's framing steered it, steps back to a simpler shape, and splits what steers the solution now from what can wait |
  | `design-architecture` | Works out a technical design, the architecture: finds how things are built and run here first, then the components and what each is for, contracts and data, the technology of each with where the choice comes from, and the migration from what runs today |
  | `plan-work` | Works out the path from an agreed technical design to the thing built: working states connected end to end from the first stage, the stages, and work items someone else can own |
  | `plan-solution` | Plans a migration, an adoption or a rollout that takes several steps, from an agreed brief |
  | `build-in-pieces` | Builds a change that is too big for one pull request, piece by piece, from an agreed brief and a spec |
  | `implement` | Runs one implementation loop: brief, spec, instructions for the implementer, build, review, pull request |
  | `review-pr` | Reviews or explains a GitHub pull request |
  | `consilium` | Reviews anything with three reviewers on different models, ranks the findings by impact and cost to change later, and acts only on what you pick |
  | `split-pr` | Rebuilds a change that is too big to review as a set of small pull requests |
  | `docs-layout` | Sets up, audits or restructures a repository's docs |
  | `eli5` | Explains something in about half a page |
  | `write-a-document` | Writes a document others will read later: confirms its purpose and readers, collects what it rests on, asks for what is missing in one round, and agrees a rough outline before the full text |
  | `write-like-human` | Writes text for people: concise, warm, free of AI-sounding phrasing |

  The skills are written for Claude Code and name its tools (asking the user, worktrees, subagents). Copilot CLI
  loads them too, and follows those steps as far as its own tools allow.

- **[rules/engineering.md](rules/engineering.md):** the rule that says when to read the base and how a
  repository's own principles relate to it. A plugin can't ship always-on instructions, so
  [hooks/session-start.sh](hooks/session-start.sh) adds the rule to each session when it starts, with the path
  of the installed base filled in.

## Install

Claude Code:

```sh
claude plugin marketplace add bzzzzzz/engineering-kit
claude plugin install eng@engineering-kit
```

Copilot CLI:

```sh
copilot plugin marketplace add bzzzzzz/engineering-kit
copilot plugin install eng@engineering-kit
```

## Develop

Load the checkout without installing it:

```sh
claude --plugin-dir .
copilot --plugin-dir .
```

Check the plugin and the hook:

```sh
claude plugin validate .
./hooks/session-start.sh | python3 -m json.tool
```

Skills point at the base as `${CLAUDE_PLUGIN_ROOT}/engineering/...`. Claude Code replaces that with the installed
path when it loads a skill; the session rule tells a tool that doesn't how to read it.

## Licence

Licensed under either of [Apache License, Version 2.0](LICENSE-APACHE) or [MIT license](LICENSE-MIT), at your
option.
