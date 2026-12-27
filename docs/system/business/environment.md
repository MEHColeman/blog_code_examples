# Business environment

The drivers are why the goal exists. The goal in `docs/backlog/goals.md` names one. [fact: docs/backlog/goals.md]

## Motivations

- **DRV-1** — A reader who opens the code of a post expects to find it there, and to be able to try it. [fact: docs/system/features/examples/stories.md UC-S-1]

## Factors outside the project

- **DRV-2** — Ruby changes. An example written for one version can behave differently on a later one, and some examples exist to show that difference. [fact: ruby_2_7_notes/keyword_arguments_2_6.rb and ruby_2_7_notes/keyword_arguments_2_7.rb]
- **DRV-3** — GitHub serves the files. The address of each one holds the repository's name, the branch name and the path, so a change to any of them breaks the links. [fact: docs/system/context.md CTX-1]
- **DRV-4** — The Pry example needs two gems made by other people. A change to them can break it. [fact: README.md, "Install"]

## Rules that bind it

- Nothing private is written here. [fact: AGENTS.md]
- A linked file keeps its path. [fact: README.md, "What it is"]
