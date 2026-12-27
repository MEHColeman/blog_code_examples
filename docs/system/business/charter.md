# Charter

## Purpose

This repository holds the Ruby scripts that posts on blog.mehcoleman.com show. A reader can open each one from the post and run it. [fact: README.md]

## The problem

- Code inside a post is hard to run, because the reader must copy it out by hand. [judgement]
- A post can show only part of a longer script. [judgement]

## Who it is for

- Readers of the posts. [fact: docs/system/context.md]
- The owner, who writes the posts and the examples. [fact: docs/system/context.md]

## Motivation

- A claim about Ruby is easier to believe when the reader can run the code that shows it. [judgement]

## Constraints

- Posts link to files by their address on `master`. A moved or renamed file breaks a post. [fact: docs/system/context.md CTX-1]
- The repository is public, so that readers can open the links. [fact: docs/system/context.md CTX-2]
- Some examples raise an error or are unsafe on purpose, and must stay that way. [fact: docs/seed.md, "Conventions"]

## How success is measured

- Every link from a post to a file here opens. [fact: docs/system/features/examples/requirements.md REQ-F-1]
- Every Ruby file parses. [fact: docs/system/features/examples/requirements.md REQ-F-2]
- A reader can tell from the comments or the name when an example fails on purpose. [judgement]
