# The examples — requirements

## Functional

- **REQ-F-1** (must) — Each file that a post links to stays at the same path. Serves: GOAL-1. Verified by: AC-1
- **REQ-F-2** (must) — Every Ruby file in the repository parses. Serves: GOAL-1. Verified by: AC-2
- **REQ-F-3** (should) — Each example runs on its own with `ruby <file>`. No example loads another. `pry_example.rb` also needs two gems, and some examples stop with an error on purpose. Serves: GOAL-1. Verified by: AC-3

## UI

None.

## Non-functional

None.
