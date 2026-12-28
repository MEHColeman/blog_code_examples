# The examples — acceptance

## AC-3 — Each example stands alone (REQ-F-3)

- No Ruby file outside `spec/` and `features/` uses `require_relative` or loads another file of the repository.
- This is read from the code. The check runs no example, so it does not show that each one runs.

## AC-2 — Every Ruby file parses (REQ-F-2)

- `just test` runs `ruby -c` on every Ruby file outside `spec/`, and fails on a syntax error.

## AC-1 — Linked files are in place (REQ-F-1)

- `features/examples.feature` lists each file that a post links to, and fails when one is missing.
