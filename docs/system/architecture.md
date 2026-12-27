# blog_code_examples — architecture

A set of Ruby scripts. Each runs on its own. No script loads another.

## Context

```mermaid
C4Context
    title blog_code_examples — who uses it
    Person(reader, "Reader", "Reads a post and opens its code")
    Person(owner, "Owner", "Writes the examples")
    System(examples, "blog_code_examples", "Example scripts")
    System_Ext(blog, "blog.mehcoleman.com", "The posts that link here")
    System_Ext(github, "GitHub", "Serves the files")
    Rel(reader, blog, "Reads")
    Rel(blog, github, "Links to files on")
    Rel(reader, github, "Opens files on")
    Rel(owner, examples, "Writes")
    Rel(examples, github, "Is kept in")
```

## Containers

```mermaid
C4Container
    title blog_code_examples — its parts
    Person(owner, "Owner")
    System_Boundary(examples, "blog_code_examples") {
        Container(scripts, "Example scripts", "Ruby", "One folder for each subject")
        Container(checks, "Checks", "RSpec and Cucumber", "Parse every script and keep linked paths")
    }
    System_Ext(service, "Check service", "Runs just check on each pushed commit")
    Rel(owner, scripts, "Runs with ruby")
    Rel(checks, scripts, "Reads")
    Rel(service, checks, "Runs")
```

## Deployment view

Nothing runs as a service.

| Part | Where it is | What puts it there |
| --- | --- | --- |
| The scripts that posts link to | GitHub, on the branch `master` | A merge into `master` |
| A script that a reader runs | The reader's own computer, with their own Ruby | The reader |
| `just check` | A container made from `containers/check/Containerfile` | A pushed commit |
