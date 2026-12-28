# Runbook

How the examples are fetched, changed, taken back and restored. Nothing here
runs as a service.

## Install

1. Run `git clone https://github.com/MEHColeman/blog_code_examples.git`.
2. Install Ruby. The pattern matching examples need Ruby 2.7 or later.
3. For `pry_example/pry_example.rb` only, run `gem install pry pry-byebug`.
4. Run one example, such as `ruby ruby_concurrency/fork_example.rb`.

Some examples stop with an error on purpose, and the comments in the file say which call. `README.md` says which take long.

## Deploy

A merge into `master` is the deployment. Posts link to files on that branch, so readers see the change at once.

1. Work on a branch. Do not move or rename a file that a post links to.
2. When a post will link to a new file, add its path to `features/examples.feature`.
3. Run `just check`. It needs RSpec and Cucumber, which are in the image of `containers/check/Containerfile`.
4. Open a pull request and merge it.

## Roll back

On a new branch, run `git revert <commit>`, or `git revert -m 1 <merge commit>` for a merge. Open the pull request and merge it.

## Back up and restore

GitHub holds everything. To restore a copy, clone the repository again. The project keeps no other data.

## When something is wrong

- A link in a post gives "not found": compare the path with `features/examples.feature`, and put the file back where it was.
- `just check` fails on a file that parses on your computer: the check uses the Ruby version named in `containers/check/Containerfile`.
