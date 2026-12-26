# blog_code_examples — task runner (just)

# List available recipes
default:
    @just --list

# Run the test suite (RSpec)
[positional-arguments]
test *args:
    bundle exec rspec "$@"
