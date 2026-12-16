# engineering-kit

How I build software, packaged as a plugin for Claude Code and GitHub Copilot CLI: an engineering knowledge base,
the skills that apply it, and a rule that tells every session to consult it.

## What's in it

- **[engineering/](engineering/README.md):** the knowledge base. The principles every project follows, the
  preferred stack, how to write Rust and TypeScript, how to design a product, a user interface, a command-line
  tool and an HTTP API, how a repository keeps its docs, and how to lay out a knowledge graph. Its README
  indexes the files.
- **[skills/](skills/):** one folder per skill.

  | Skill | What it does |
  | --- | --- |
  | `design` | Works out a product or a feature area before building it: a brief agreed first, then one step at a time |
  | `design-one-shot` | Drafts the whole design of a small project in one go, from the owner's goals, then shapes it by their remarks |
  | `design-brief` | Writes a short pre-design to agree on before designing: the why, the what, the scope and the approach |
  | `collaborator` | Looks at a design with a fresh view through the eyes of the people it touches (users, operators, managers, stakeholders), shows where the owner's framing steered it, steps back to a simpler shape, and splits what steers the solution now from what can wait |
  | `design-finalize` | Rewrites a design's opening as prose and makes the whole doc read on its own, without changing what it decides |
  | `plan-solution` | Plans a migration, an adoption or a rollout that takes several steps |
  | `build-in-pieces` | Builds a change that is too big for one pull request, piece by piece |
  | `implement` | Runs one implementation loop: spec, build, review, pull request |
  | `review-pr` | Reviews or explains a GitHub pull request |
  | `consilium` | Reviews anything with three reviewers on different models, ranks the findings by impact and cost to change later, and acts only on what you pick |
  | `split-pr` | Rebuilds a change that is too big to review as a set of small pull requests |
  | `docs-layout` | Sets up, audits or restructures a repository's docs |
  | `knowledge-graph` | Builds or reorganises a layered knowledge base over many sources, with a review of its structure first |
  | `eli5` | Explains something in about half a page |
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
