# codepath-tip102-summer-26

codepath tip-102 problem sets (taken in summer 2026), written in Python and checked with pytest

The repo has solutions and tests only. The problem statements stay on the CodePath course site.

## Units

Each week covers one unit, which contains two sessions (Day 1 and day 2). The last column links to CodePath's own [breakout problem solutions](https://guides.codepath.org/compsci/TIP102-Breakout-Problem-Solutions) for that session.

| Week / Unit | Topic | Session 1 | Session 2 | CodePath solutions |
|---|---|---|---|---|
| 1 | Foundations | [week-01/day-01](week-01/day-01) | [week-01/day-02](week-01/day-02) | [Session 1](https://guides.codepath.org/compsci/TIP102-Unit-1-Session-1) · [Session 2](https://guides.codepath.org/compsci/TIP102-Unit-1-Session-2) |
| 2 | Dictionaries (Hash Maps) and Sets | [week-02/day-01](week-02/day-01) | [week-02/day-02](week-02/day-02) | [Session 1](https://guides.codepath.org/compsci/TIP102-Unit-2-Session-1) · [Session 2](https://guides.codepath.org/compsci/TIP102-Unit-2-Session-2) |
| 3 | Stacks and Queues, Two Pointers, and Big O Notation | [week-03/day-01](week-03/day-01) | [week-03/day-02](week-03/day-02) | [Session 1](https://guides.codepath.org/compsci/TIP102-Unit-3-Session-1) · [Session 2](https://guides.codepath.org/compsci/TIP102-Unit-3-Session-2) |
| 4 | OOP and Linked Lists I | [week-04/day-01](week-04/day-01) | [week-04/day-02](week-04/day-02) | [Session 1](https://guides.codepath.org/compsci/TIP102-Unit-4-Session-1) · [Session 2](https://guides.codepath.org/compsci/TIP102-Unit-4-Session-2) |
| 5 | Linked Lists II | [week-05/day-01](week-05/day-01) | [week-05/day-02](week-05/day-02) | [Session 1](https://guides.codepath.org/compsci/TIP102-Unit-5-Session-1) · [Session 2](https://guides.codepath.org/compsci/TIP102-Unit-5-Session-2) |
| 6 | Recursion I and Linked Lists III | [week-06/day-01](week-06/day-01) | [week-06/day-02](week-06/day-02) | [Session 1](https://guides.codepath.org/compsci/TIP102-Unit-6-Session-1) · [Session 2](https://guides.codepath.org/compsci/TIP102-Unit-6-Session-2) |
| 7 | Recursion II and Divide and Conquer Algorithms | [week-07/day-01](week-07/day-01) | [week-07/day-02](week-07/day-02) | [Session 1](https://guides.codepath.org/compsci/TIP102-Unit-7-Session-1) · [Session 2](https://guides.codepath.org/compsci/TIP102-Unit-7-Session-2) |
| 8 | Binary Trees I | [week-08/day-01](week-08/day-01) | [week-08/day-02](week-08/day-02) | [Session 1](https://guides.codepath.org/compsci/TIP102-Unit-8-Session-1) · [Session 2](https://guides.codepath.org/compsci/TIP102-Unit-8-Session-2) |
| 9 | Binary Trees II | [week-09/day-01](week-09/day-01) | [week-09/day-02](week-09/day-02) | [Session 1](https://guides.codepath.org/compsci/TIP102-Unit-9-Session-1) · [Session 2](https://guides.codepath.org/compsci/TIP102-Unit-9-Session-2) |
| 10 | Graphs I | [week-10/day-01](week-10/day-01) | [week-10/day-02](week-10/day-02) | [Session 1](https://guides.codepath.org/compsci/TIP102-Unit-10-Session-1) · [Session 2](https://guides.codepath.org/compsci/TIP102-Unit-10-Session-2) |
| 11 | Mixed Practice I | [week-11/day-01](week-11/day-01) | [week-11/day-02](week-11/day-02) | [Session 1](https://guides.codepath.org/compsci/TIP102-Unit-11-Session-1) · [Session 2](https://guides.codepath.org/compsci/TIP102-Unit-11-Session-2) |
| 12 | Mixed Practice II | [week-12/day-01](week-12/day-01) | [week-12/day-02](week-12/day-02) | [Session 1](https://guides.codepath.org/compsci/TIP102-Unit-12-Session-1) · [Session 2](https://guides.codepath.org/compsci/TIP102-Unit-12-Session-2) |

## Layout

```
references/              shared classes: Node, TreeNode, Villager, Player
  UPI.md                 Understand / Plan / Implement checklist
week-01/ … week-12/
  day-01/, day-02/
    prob-set-01/         version 1 of the set
      prob01.py          one function per file, named after the problem
      tests/             test_prob01.py, …, conftest.py
    prob-set-02/         version 2 of the set
    session-notes/       scratch work from class
additional-prob-sets/    extra practice (recursion)
```

Each `probNN.py` holds a single function matching the problem's signature. Debugging and code-review problems have no file.

## Setup

You need Python 3.12+ and [`just`](https://github.com/casey/just).

With Nix:

```bash
devenv shell
```

Without Nix:

```bash
uv sync
source .venv/bin/activate
```

`devenv shell` also installs a pre-commit hook that runs `ruff format` on the Python files you commit. If the hook reformats a file, the commit stops: stage the files again and commit again.

## Running tests

```bash
just test week-05/day-01/prob-set-01   # one problem set
just test prob05.py                    # one problem (also 05, prob05, prob05.py), run from inside its prob-set
just test-all                          # every set, one at a time
```

Run tests one set at a time. Every set has its own `test_prob01.py`, so a single `pytest` at the repo root fails on duplicate module names.

A test for an unwritten solution is skipped, not failed. A solution counts as unwritten while any function in its file is still a bare `pass`. A failing test is a real failure.

## Shared classes

`Node`, `TreeNode`, `Villager`, and `Player` are each defined once in `references/`. Import them from any set:

```python
from references import Node
```

`pyproject.toml` puts the repo root on `sys.path`, so the import works without extra setup.
