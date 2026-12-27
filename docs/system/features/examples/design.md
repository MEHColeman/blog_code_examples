# The examples — design

## Decisions

- **DES-1 — The check parses the examples and does not run them.** Some raise an error on purpose, one waits at a debugger prompt, and some run for minutes. Serves: REQ-F-2.
- **DES-2 — There is no Gemfile.** Only the Pry example needs gems, and the check does not load it. Serves: REQ-F-3.

## Superseded decisions

None.
