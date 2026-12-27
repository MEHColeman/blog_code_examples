# blog_code_examples — task runner (just)

# List available recipes
default:
    @just --list

# Run the RSpec tests. Where rspec is not on the path, build the check image
# with podman and run them in it.
[positional-arguments]
test *args:
    #!/usr/bin/env bash
    set -euo pipefail
    if command -v rspec >/dev/null 2>&1; then exec rspec "$@"; fi
    podman build -t localhost/blog_code_examples-check:current -f containers/check/Containerfile .
    common="$(git rev-parse --path-format=absolute --git-common-dir)"
    exec podman run --rm --network none --userns=keep-id -e HOME=/tmp \
        -v "$PWD:$PWD:Z" -v "$common:$common:z" -w "$PWD" \
        localhost/blog_code_examples-check:current rspec "$@"

# Run the acceptance features with cucumber, in the strict form: an undefined or
# pending step fails the run, and so does a run of no scenario. A scenario
# tagged @known-defect is left out.
# Runs directly when cucumber is on the path.
# Otherwise it runs this recipe again inside the project's development image
# with podman: localhost/dev-<name>:current, <name> being the project's top
# folder in lower case, or localhost/dev-default:current when that image does
# not exist. Arguments go to the runner. Added by features-scaffold.
[positional-arguments]
features *args:
    #!/usr/bin/env bash
    set -euo pipefail
    if command -v cucumber >/dev/null 2>&1; then
        export CUCUMBER_PUBLISH_QUIET="${CUCUMBER_PUBLISH_QUIET:-true}"
        out="$(mktemp)"
        trap 'rm -f "$out"' EXIT
        cucumber --strict --tags 'not @known-defect' "$@" | tee "$out"
        # An old cucumber reads the tag filter as a name, runs nothing and passes.
        if grep -q '^0 scenarios' "$out"; then
            echo "features: no scenario ran (cucumber $(cucumber --version))" >&2
            exit 1
        fi
        exit 0
    fi
    command -v podman >/dev/null 2>&1 || {
        echo "features: cucumber is not on the path and podman is not either" >&2
        exit 1
    }
    top="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
    common="$(git rev-parse --path-format=absolute --git-common-dir 2>/dev/null || echo "$top/.git")"
    main="$top"
    case "$common" in */.git) main="${common%/.git}" ;; esac
    name="$(basename "$main" | tr '[:upper:]' '[:lower:]')"
    image="localhost/dev-$name:current"
    podman image exists "$image" 2>/dev/null || image="localhost/dev-default:current"
    cmd=(podman run --rm --userns=keep-id -e HOME=/tmp -v "$top:$top:Z")
    case "$common/" in "$top"/*) ;; *) cmd+=(-v "$common:$common:z") ;; esac
    exec "${cmd[@]}" -w "$top" "$image" just features "$@"

# Everything the check service runs on each pushed head.
check: test features
