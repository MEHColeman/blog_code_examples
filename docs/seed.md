# blog_code_examples — seed

Ruby example scripts for posts on blog.mehcoleman.com. The repository is public.

**Stack:** Ruby

## Layout

| Path | What it holds |
| --- | --- |
| `pry_example/` | A script that stops in the Pry debugger |
| `ruby_2_7_notes/` | Keyword argument and pattern matching examples |
| `ruby_concurrency/` | Counters, forks, threads and a benchmark |
| `ruby_self/` | Method chaining with and without `self` |
| `spec/` | A test that every Ruby file parses |
| `features/` | Cucumber scenarios and their steps |
| `containers/check/` | The image the check runs in |

## Commands

| Command | What it does |
| --- | --- |
| `ruby <file>` | Runs one example |
| `just test` | Parses every Ruby file |
| `just features` | Runs the scenarios |
| `just check` | Both |

## Documents

| Document | What it holds |
| --- | --- |
| `docs/system/features/` | Requirements, stories, design and acceptance |
| `docs/system/architecture.md` | C4 diagrams and parts |
| `docs/system/context.md` | Who it is for, and what limits it |
| `docs/system/business/` | Why it exists, for whom, its scope and strategy |
| `docs/system/runbook.md` | Install, change, roll back and restore |
| `docs/backlog/goals.md` | What the project is for |
| `docs/record/test-results.md` | The test that covers each acceptance entry |
| `CHANGELOG.md` | What changed, by month |
| `docs/record/journal/` | What happened |

## Conventions

- A linked file keeps its path. `features/examples.feature` lists them.
- An example may raise an error or be unsafe on purpose. Its comments or its
  name say so. Do not repair it.
- Tasks are GitHub issues.

## Identifiers

| Prefix | Defined in | What it names |
| --- | --- | --- |
| `GOAL` | `docs/backlog/goals.md` | Goals |
| `REQ` | each feature's `requirements.md` | `REQ-F-n`, `REQ-U-n`, `REQ-N-n` |
| `UC` | each feature's `stories.md` | `UC-n`, `UC-S-n` |
| `DES` | each feature's `design.md` | Design decisions |
| `AC` | each feature's `acceptance.md` | Verified criteria |
| `CTX` | `docs/system/context.md` | Constraints |
| `DRV` | `docs/system/business/environment.md` | Drivers, the reasons for the goal |
| `STK` | `docs/system/business/stakeholders.md` | Stakeholders |
| `SCOPE` | `docs/system/business/scope.md` | What is in scope and what is out |
| `STRAT` | `docs/system/business/strategy.md` | How the goal is reached |
