# codepath-tip102-summer-26

CodePath TIP-102 Summer 2026 — weekly problem sets in Python.

## No Code From Claude

Claude never writes or edits code in this repo: no solutions, no tests, no stubs, no fixes.
The user writes all of it. Claude may explain, give hints, review, and run tests through `just`.

## Project Structure

```
references/              # central shared classes: Node, TreeNode, Villager, Player; UPI.md checklist
week-XX/
  day-XX/
    prob-set-XX/         # solution files: prob01.py, prob02.py, ...
      tests/             # test files: test_prob01.py, conftest.py
    session-notes/       # scratch files and notes from class
```

Directories use zero-padded numbers: `week-01`, `day-01`, `prob-set-01`.

## Running Tests

Tests live in a `tests/` folder INSIDE each prob-set. Run one set with one path:

```bash
just test week-05/day-01/prob-set-01 # run all problems within a problem set
just test prob05.py # one problem (also 05, prob05, prob05.py), run from inside its prob-set
just test-all # run all problems against their test cases
```

Run tests per prob-set, NOT the whole repo — one `pytest` at the root collides on duplicate `test_probNN.py` module names across sets.
Each `tests/` has a `conftest.py` that puts the parent prob-set dir on `sys.path`,
so tests import `from probNN import probNN` (and `from references import Node`) with
no manual path setup. That conftest also reports unwritten solutions as **skipped**:
it reads `probNN.py` and skips the test while any function there is still a bare
`pass`. Solutions stub with `pass`, never `raise NotImplementedError`. A test that
fails (rather than skips) is a real failure — don't weaken the test to pass.

Shared classes (`Node`, `Villager`, `Player`, …) live in one central repo-root
`references/` package, each defined once as the superset version and imported via
`from references import ...`. `pyproject.toml` puts the repo root on `sys.path`
(`pythonpath = ["."]`) so the import resolves from any set.

## Python Version

The `justfile` calls plain `pytest` from PATH, so it works without Nix. Get pytest one of two ways:
- With Nix: `devenv shell` (from `devenv.nix`) gives a Python with pytest, no venv.
- Without Nix: install it from `pyproject.toml`, e.g. `uv sync` then activate `.venv`.

`devenv shell` installs a pre-commit hook that runs `ruff format` on staged Python files.
If it reformats a file, the commit stops: re-stage and commit again.

The repo holds solutions and tests only — no problem statements.

`README.md` maps week N to Unit N (names from the user), day 1/2 to Sessions 1/2, and links each session to
https://guides.codepath.org/compsci/TIP102-Unit-N-Session-S. That wiki's unit order predates the 2026 course and may not match it.

## Key Rules

- Run tests through `just`, with pytest on PATH (inside `devenv shell` or an activated `.venv`)
- Zero-padded directory names only (`week-01` not `week-1`)
- One function per `probXX.py` file matching the problem signature exactly
- Skip `probXX.py` for debugging/review problems (no implementation file needed); delete if one already exists
- When a week has two problem set versions, use separate `prob-set-01/` (v1) and `prob-set-02/` (v2) directories
