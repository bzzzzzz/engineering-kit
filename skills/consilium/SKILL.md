---
name: consilium
description: >-
  Use when the user runs /consilium, or asks for several independent opinions
  on something: "consilium on this PR", "review this design with three
  models", "get a second and third opinion". Runs three read-only reviewers on
  three model families (Gemini Neon, Claude Opus, GPT Astra) over whatever the
  user names: a PR, a branch, files, a design, a plan. Each stays at the
  subject's level and rates its findings by direct impact and by how hard
  they are to change later. Merges the three reports into one prioritised list
  with suggestions, and acts only on what the user picks.
argument-hint: "[what to review] [angles to review it from]"
user-invocable: true
---

# Consilium

Three reviewers on three different models look at the same thing on their own. Where they agree, the finding is
probably real; where only one sees it, it may be a blind spot of the other two, or a mistake. You coordinate: set
up the review, merge what comes back, and let the user decide what to act on.

## 1. Set up the review

1. **The subject** is what the user names. If they name nothing, it's the main subject of the latest discussion.
   Make it readable for the reviewers: local paths, a diff command against the merge base, or for a pull request a
   fresh checkout as in `review-pr` step 2. Text that only lives in the conversation goes into the brief itself.
2. **The level** of the subject, in one phrase: "a small change to one module", "the design of a sync subsystem",
   "a migration plan". It decides how deep the reviewers go.
3. **The angles** are the user's, if they gave any, and then only those. Otherwise derive them from the level:
   - code: the "Look for" list in `implement` step 7 and the checks in `review-pr` steps 5 to 7;
   - a design: the four kinds of finding in "Reviewing a step" of
     `${CLAUDE_PLUGIN_ROOT}/engineering/design/product.md` (contradiction, gap, ambiguity, unneeded; its caps don't
     apply here), and the design file of each surface it touches (`ux.md`, `cli.md`, `api.md`);
   - a plan: the order and the per-step questions in `plan-solution` step 5, and what is still unknown;
   - anything else: what a staff engineer would check on that kind of thing.
4. **The yardstick** is the repository's principles doc (`docs/dev/engineering-principles.md`, or what its
   `CLAUDE.md` names), or the files of `${CLAUDE_PLUGIN_ROOT}/engineering/` that apply when it has none. It is what
   findings are judged against within the angles, not an angle of its own.

Post one line with the subject, the level, the angles and the yardstick, so the user can correct them, and go on
without waiting.

## 2. Run three reviewers

Start three fresh general-purpose subagents in parallel, read-only, each with the same brief and a different model:

- **Neon:** the newest Gemini Neon the tool offers (in Copilot CLI, `gemini-4-neon` at the time of writing);
- **Opus:** the newest Claude Opus (`opus` in Claude Code, `claude-opus-5.5` in Copilot CLI);
- **Astra:** the newest GPT Astra (in Copilot CLI, `gpt-6.2-astra`).

Every reviewer covers every angle: the overlap is what shows which findings are real. When a model isn't offered
(Claude Code has no Gemini or GPT), run that seat on the closest model that isn't already in a seat. When there is
none, drop the seat and run with fewer. Say what ran where in the report.

```
Review <the subject> and report findings. Read only: don't edit, commit, push,
post, or run anything that changes state.

## The subject
<what it is, why it exists, and how to read it: paths, a diff command, a
checkout, or the text itself>

## The level
This is <the level>. Review it at that level:
- A code change is judged on correctness, its own design, its tests and its
  fit with the code around it. Don't redesign the system around it. Raise a
  system-level concern only when the change has a serious consequence there
  (a stored format, a public contract, a security boundary, a cost that grows
  with use), once, in the change's own terms.
- A design or a plan is judged on its parts, contracts, data, failure modes,
  order and cost. Go into implementation only when a detail decides whether
  the design can work at all.
- A thought from below the level that changes nothing at this level gets one
  line under Parked, and no more.
<for a design: "Staying at the level" from product.md, verbatim>

## Angles
<the angles>

Review from these angles only. Read <the yardstick> first and judge against
it within these angles; a finding that rests on a rule names it.

## Rules
- Verify each finding in the subject. Cite `path:line`, or quote the
  statement you challenge.
- A finding that asks for more (a guard, a case, a check, a limit) names the
  real caller, data or actor that reaches it. If nothing reaches it today, it
  isn't a finding.
- Look as hard for what should come out as for what is missing.

## Rating
Rate each finding twice.
- Impact, if it ships as it is: critical (data loss, a security hole, a
  broken main path, or it can't do what it's for), high (wrong behaviour in
  normal use, a part that doesn't do its job), medium (a less common but
  reachable path, a real but bounded cost), low (rough edges, clarity, docs).
- Cost to change later: what it takes to undo once it has shipped, counting
  the code and anything it has written or others have built on. Hard
  (one-way: a stored format, a schema, a contract others build on, a boundary
  many places reach through, data already written wrong), medium (several
  owned call sites to move), easy (local, or isolated behind an interface so
  the change stays in one place).
Priority starts from impact (critical P0, high P1, medium P2, low P3), moves
one step higher when the cost is hard, and one step lower when it's easy
unless the impact is critical, within P0 to P3. So a choice that looks
important but sits behind a good interface ranks below one that will be
expensive to undo.

## Report
Findings, highest priority first. For each: priority, impact, cost to change,
where, what is wrong, a concrete scenario, the change you suggest, and your
confidence. Then Parked lines, if any. If nothing is worth changing, say so;
don't pad the list.
```

If a reviewer fails or returns no report, go on with the others and say which seat is missing.

## 3. Merge and report

1. **Merge** the same issue raised by several reviewers into one finding, tagged with who raised it ("Neon,
   Astra"). Where they rated it differently, check it against the subject and the scale, pick one rating, and show
   the spread ("P1; Opus said P2").
2. **Drop** a finding you verify is wrong, or that breaks the level rule, and say so in one line.
3. **Report** briefly: the subject, the level, the angles and which model ran each seat; then the findings grouped
   by priority, numbered across the list, each in one to three lines (what, where, who raised it, impact and cost,
   the suggestion); then the parked lines and the drops.
4. **Ask** which numbers to act on. Act on nothing until the user answers, and then only on what they picked.
