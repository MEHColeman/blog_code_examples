# The examples — stories

## Actors

- **Reader** — reads a post and opens its code.
- **Owner** — writes the posts and the examples.

## Use cases

**UC-1 — A reader opens the code of a post.** Actor: Reader. Goal: see and try the code. Main flow: 1. the reader follows a link in a post; 2. the file opens; 3. the reader runs it with Ruby. Variations: the script raises an error on purpose, and its comments say so. Serves: REQ-F-1, REQ-F-3.

## User stories

- **UC-S-1** (serves REQ-F-1, REQ-F-2; from UC-1) — As a reader, I want the linked file to be there and to be valid Ruby, so that I can try what the post says.
