pytest := "nixpkgs#python3Packages.pytest"

default:
    @just --list

[no-cd]
test set=".":
    nix shell {{pytest}} -c pytest -v --color=yes {{set}}

test-all:
    nix shell {{pytest}} -c just _all

_all:
    #!/usr/bin/env bash
    for d in $(find week-* -type d -name tests | sort); do
      s=$(dirname "$d")
      echo; echo "### $s"
      timeout 10 pytest -v --color=yes "$s" || [ $? -ne 124 ] || printf '\n\033[1;31m!!! %s timed out after 10s\033[0m\n' "$s"
    done

clean:
    find . -path ./.git -prune -o -type d \( -name __pycache__ -o -name .pytest_cache \) -prune -exec rm -rf {} +
