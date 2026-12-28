# Goals and strategy

The one goal is in `docs/backlog/goals.md`, and it names its driver. This page says how the project means to reach it. [fact: docs/backlog/goals.md]

## How

- **STRAT-1** — List each linked file in a test, so that a moved or deleted file is found. Serves: GOAL-1. [fact: features/examples.feature]
- **STRAT-2** — Parse every script and run none. Serves: GOAL-1. [fact: docs/system/features/examples/design.md DES-1]
- **STRAT-3** — Keep each example to one file that needs only Ruby, where that is possible. Serves: GOAL-1. [fact: docs/system/features/examples/design.md DES-2]

## What is given up

- An example can parse and still not do what its post says, because the check does not run it. [fact: README.md, "Test"]
- Folder and file names cannot be improved once a post links to them. [fact: README.md, "What it is"]

## Known gaps

- The repository names no licence, so a reader is not told whether they may reuse the code. [fact: https://github.com/MEHColeman/blog_code_examples]
- The list of linked files is kept by hand. A new link in a post is not checked until its file is added to the list. [fact: features/examples.feature]
