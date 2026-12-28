# Scope

What the repository holds and what it does not. [fact: README.md]

## In

- **SCOPE-1** (in) — Ruby scripts that a post shows, each one complete in itself. Serves: GOAL-1. [fact: docs/system/features/examples/requirements.md REQ-F-3]
- **SCOPE-2** (in) — A check that each linked file is in its place and that every file parses. Serves: GOAL-1. [fact: docs/system/features/examples/requirements.md]
- **SCOPE-3** (in) — The two scripts in `ruby_self/`. No post links to them. Serves: GOAL-1. [fact: README.md, "What it is"]

## Out

- **SCOPE-4** (out) — The text of the posts. It is on blog.mehcoleman.com. [fact: README.md]
- **SCOPE-5** (out) — A library for use in other programs. No script loads another, and there is no gem. [fact: docs/system/architecture.md]
- **SCOPE-6** (out) — Running the examples as part of the check. Some fail on purpose, one waits for input, and some run for minutes. [fact: docs/system/features/examples/design.md DES-1]
- **SCOPE-7** (out) — Bringing an old example up to date with a newer Ruby. An example shows the version its post is about. [judgement]
