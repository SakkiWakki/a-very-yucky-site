# CLAUDE.md

Operating instructions for Claude Code in this repo. This is workflow/config,
not formal documentation — see the authorship split at the bottom.

## What this repo is

A personal website built as a deliberately polyglot system
demonstrating systems engineering across many languages and the communication
specs between their layers. The interaction boundaries between layers are the
point, not the language count.

The project is built up one layer at a time, starting with Svelte + Gleam, with
each new layer added alongside the interaction spec that connects it.

## Authorship rules — READ FIRST

Authorship is governed by [AI_POLICY.md](AI_POLICY.md). Before writing or editing
anything, respect it. In particular:

- **Formal documentation and design logs are human-only.** Do not author or edit
  `.md` files or comments that are documentation/design records unless explicitly asked.
- **Security-related and architecturally load-bearing code is human-only.** Do
  not write it. Suggestions are fine; authoring is not.
- **The human must be able to understand and defend every line.** Prefer small,
  reviewable diffs and explain non-obvious choices.

## Comment standard

Do not write comments yourself, unless it's necessary for the human to clean up as a design decision

## Conventions

- `slop/` is gitignored — scratch space, system-specific tooling,
  and AI samples kept for learning/reference. Nothing in there is part of the
  repo proper.
- Commits should be directly made by the AI for every direct change it makes itself to tracked files in the repo proper. This covers implementing a design decision the human has made, and boilerplate/refactor work — not suggestions, examples, or exploration, which change nothing. Commit with `git`, using a factual message and a `Co-Authored-By: Claude` trailer so the AI-authored diff is visible in history.

## Build & run

<!-- TODO(scaffold): fill in per layer as they land. No build exists yet —
the polyglot project hasn't started. Will document: how to build each layer,
how to run the dev loop, how to run tests. -->

## Project layout

<!-- TODO(scaffold): document the directory-per-layer structure once it exists.
Right now the only real content is the policy/config files at root; the earlier
Svelte+Gleam exploration lives in slop/ (ignored). -->

## TODO(human): things only you should write here
This section will be updated with design decisions as the repo is built. 

---

*Authorship of this file: the repo-facts, conventions, and scaffolding above were
AI-drafted and human-reviewed (AI-assisted, in-loop per AI_POLICY.md). The
`TODO(human)` sections are reserved for the human to author directly, since they
encode policy/judgment rather than transcription.*
