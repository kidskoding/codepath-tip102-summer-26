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

[no-cd]
pdf set=".":
    typst compile --root {{justfile_directory()}} {{set}}/problem-set.typ

pdf-all:
    find . -name problem-set.typ -exec typst compile --root . {} \;

book:
    #!/usr/bin/env bash
    {
      echo '#import "/typst/template.typ": book'
      echo '#show: book.with(title: "CodePath TIP-102 Summer 2026")'
      week= day= extra=
      for f in $(find week-* additional-prob-sets -name problem-set.typ | sort); do
        echo '#pagebreak(weak: true)'
        IFS=/ read -r a b _ <<< "$f"
        if [[ $a == week-* ]]; then
          [[ $a != "$week" ]] && week=$a && echo "= Week ${a#week-}"
          [[ $a/$b != "$day" ]] && day=$a/$b && echo "== Day ${b#day-}"
        else
          [[ -z $extra ]] && extra=1 && echo "= Additional Problem Sets"
          echo "== $b"
        fi
        echo "#include \"/$f\""
      done
    } | typst compile --root . - problem-sets.pdf

clean:
    find . -path ./.git -prune -o -type d \( -name __pycache__ -o -name .pytest_cache \) -prune -exec rm -rf {} +
