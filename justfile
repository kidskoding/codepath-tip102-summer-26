default:
    @just --list

[no-cd]
test set=".":
    pytest -v --color=yes {{ if set =~ '^[0-9]$' { "tests/test_prob0" + set + ".py" } else if set =~ '^[0-9]{2}$' { "tests/test_prob" + set + ".py" } else if set =~ '^prob[0-9]+(\.py)?$' { "tests/test_" + trim_end_match(set, ".py") + ".py" } else { set } }}

alias t := test

test-all:
    for s in $(dirname week-*/day-*/*/tests); do printf '\n### %s\n' "$s"; timeout 10 pytest -q "$s"; done

clean:
    find . -path ./.git -prune -o -type d \( -name __pycache__ -o -name .pytest_cache \) -prune -exec rm -rf {} +
