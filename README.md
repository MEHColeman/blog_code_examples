# blog_code_examples

**Stack:** Ruby

## What it is

Ruby example scripts for posts on blog.mehcoleman.com. Posts link to files here
by their address on `master`, so **never move or rename a linked file**: the
link in the post would break.

| Folder | Linked from |
| --- | --- |
| `pry_example/` | Pry (2012-09-28) |
| `ruby_2_7_notes/` | Ruby 2.7 Notes (2020-02-02) |
| `ruby_concurrency/` | Ruby & the Multicore CPU: Part Three – Processes and Threads (2020-04-28) |
| `ruby_self/` | No post links to it |

## Install

```
git clone git@github.com:MEHColeman/blog_code_examples.git
```

The repository has no Gemfile. `pry_example/pry_example.rb` needs the `pry` and
`pry-byebug` gems. The other examples use only what comes with Ruby.

## Run

Each file is a script of its own, for example:

```
ruby ruby_concurrency/fork_example.rb
```

Some stop with an error on purpose, to show a call that Ruby refuses. The
comments in the file say which call. Several concurrency examples start 8000
threads, and `safer_counter_example.rb` takes more than ten minutes.

## Test

```
just check
```

It needs `just`, and either RSpec and Cucumber or podman. With podman it builds
`containers/check/Containerfile` and runs in that image.

It checks that every Ruby file parses, that each linked file is still there, and
that the paths in the documents exist. It does not run the examples.

Tasks are GitHub issues of this repository. `docs/seed.md` is the orientation
for agents.
