---
name: format-problem-set
description: Use when given raw copy-pasted problem set text (from CodePath, LeetCode, HackerRank, etc.) and asked to create a structured Typst problem set. Triggers on phrases like "make a problem set", "format this into typst", "create a problem file", or when raw problem text is pasted alongside a request to save/format it.
---

# Format Problem Set

## Overview

Convert raw copy-pasted problem text into a clean, structured Typst file (`problem-set.typ`) formatted like a HackerRank/CodePath problem set. One problem per `=` heading, consistent structure throughout.

## Non-algorithmic problems → mark (SKIPPED), no stub

If a problem is NOT an algorithmic implementation problem — i.e. there is no
function for the student to write — it gets SKIPPED. This covers discuss/compare
problems ("compare your solution to the one below", "which do you prefer?",
"discuss with your podmates"), debug/review/trace problems, and any prompt whose
"answer" is prose rather than code.

For a skipped problem:
- In `problem-set.typ`, title it `= Problem N: [Title] (SKIPPED)` and keep a short
  Description so the numbering stays intact, but DO NOT add a Function Signature,
  Examples, or Constraints section. A one-line note like
  `_Discussion/comparison problem — no implementation._` is enough.
- Create NO `probNN.py` stub for it.
- The `examples-to-tests` step also skips it (no signature = no test).

A problem that DOES have a function to implement but also asks a discussion
question (e.g. "implement X, then discuss the tradeoffs") is NOT skipped — format
it normally; the discussion prompt is just dropped.

**Exception — code-along problems get a starter file.** Some problems have no
function but DO ask the student to write code: instantiate an object, update an
attribute, link nodes by hand, build a tree from given nodes. Mark these `(SKIPPED)`
in `problem-set.typ` the same way (no test is possible), but still create
`probNN.py` holding the problem's starter code: the given class (or
`from references import Node`), any setup carried over from the previous problem,
and a `# ... here` comment saying what to write. Never leave a `probNN.py` blank.

```python
# prob10.py — "insert timmy between tom_nook and tommy"
from references import Node

# Linked list from Problem 9: tom_nook -> tommy
tom_nook = Node("Tom Nook")
tommy = Node("Tommy")
tom_nook.next = tommy

# Create timmy and insert it between tom_nook and tommy here
```

## Output File Location

Save to the most relevant path in the project. Default:
```
week-XX/day-XX/prob-set-XX/problem-set.typ
```
Ask user if path is unclear.

## Typst Template

The file imports the shared template in `typst/template.typ`, which adds the title,
a clickable table of contents of every `= Problem` heading, a divider line before each problem,
and renders ```` ```mermaid ```` blocks as diagrams. Build the PDF with
`just pdf week-XX/day-XX/prob-set-XX`.

````typst
#import "/typst/template.typ": problem-set
#show: problem-set.with(title: "Problem Set: [Topic] — Week X, Day X")

= Problem N: [Title]
== Description
[Problem description written in second-person, present tense. Clean prose, no raw formatting artifacts from the source.]

*A solution is considered valid if:*
- Condition 1
- Condition 2

== Function Signature
```python
def probNN(param: type) -> return_type:
    pass
```

*Example 1:*

```
Input:  ...
Output: ...
```

*Example 2:*

```
Input:  ...
Output: ...
```

== Constraints
- Constraint 1 (if stated)
````

**Always name the function `probNN` (matching the problem number), even when the
problem says "write a function `foo()`".** Keep the param names exactly as given —
only the name is overridden — and type-hint every param and the return.

Typst is not Markdown. Bold is `*x*`, italic is `_x_`. Outside code spans, escape
`\#`, `\$`, `\@`, `\<`, `\*` and `\_` — a bare `@word` is a reference and fails to
compile. Run `just pdf` after writing to confirm it builds.

## Single-problem folders: `demo-problem/` and `mock-interview/`

These folders hold ONE problem each, not a set. They get `probNN.md` (not
`problem-set.typ`), plus `probNN.py` and `tests/` in the same folder:

```
week-XX/day-XX/demo-problem/
  prob01.md
  prob01.py
  tests/conftest.py
  tests/test_prob01.py
```

Same body as the template above, but the header carries a **Source** line:

```markdown
# Demo Problem: [Title]
**Source**: https://leetcode.com/problems/<slug>/

### Description
...
```

**Always fill in the Source URL.** If the problem comes from LeetCode, link the
canonical `https://leetcode.com/problems/<slug>/` (strip `/description/` and any
query string). Same for HackerRank/NeetCode/etc — link the actual problem page.
If the user gave no URL and the problem is a recognizable LeetCode problem, write
the URL from its slug. Only leave `**Source**:` blank when it's an original
CodePath problem with no public page.

Mock-interview folders use `# Mock Interview: [Title] — Week X` as the header,
otherwise identical (Source line included).

## Also create probNN.py stub files

After writing `problem-set.typ`, create one `probNN.py` solution stub per problem
in the SAME `prob-set-XX/` dir (zero-padded, matching the problem number):

```
week-XX/day-XX/prob-set-XX/
  problem-set.typ
  prob01.py
  prob02.py
  ...
```

Each stub holds only the exact function signature from that problem, with a `pass`
body — plus any class (e.g. `Node`) the signature depends on:

```python
# prob03.py
from references import Node


def prob03(suspect_ratings: Node | None, threshold: int) -> Node | None:
    pass
```

The test conftest detects a `pass`-only body and reports unwritten solutions as
**skipped** rather than failed, so `pass` costs nothing. Never `raise
NotImplementedError`.

Rules for stubs:
- **Check the dir first (`ls`). If a `probNN.py` already has content, NEVER touch
  it** — not the stub, not a rewrite, nothing, whether it holds real code or a
  `pass` stub. Create stubs for problem numbers with no file, AND fill any existing
  `probNN.py` that is empty or whitespace-only (a blank file breaks the test
  import). Never leave a `probNN.py` blank.
- One file per problem, `probNN` matching the `= Problem N` number.
- **Both the FILE and the FUNCTION are named `probNN` by problem number — ignore what
  the problem calls the function.** "Write a function `welcome(name)`" → file
  `prob01.py` holding `def prob01(name):`. Not `welcome.py`, not `def welcome`.
- Copy the param NAMES exactly as given; only the function name is overridden to
  `probNN`. Don't invent, drop, or rename params.
- **Always type-hint every param and the return (`-> type`), even though the source
  gives none.** Infer the types from the description and examples, using modern
  syntax: `list[int]`, `dict[str, int]`, `tuple[int, int]`, `X | None`. A node param
  that can be empty is `Node | None` / `TreeNode | None` (import the class from
  `references`); a function that only prints returns `-> None`; a value of mixed
  types (e.g. room numbers that are `int` or `str`) is `int | str`. Use the SAME
  hinted signature in the `problem-set.typ` Function Signature block and the stub.
  If the source already has hints, keep them.
- **Two exceptions to the `probNN` name.** (1) Class-DEFINITION problems: methods keep
  their given names (`def set_catchphrase(self, ...)`) — `probNN` names a module-level
  function, not a method. (2) A problem asking for TWO functions (e.g. "write it
  iteratively AND recursively") keeps both given names — they can't both be `probNN`.
- **Skip debug/review problems** — if a problem has no function to implement (it's
  "find the bug" / "trace this code" / discuss), don't create a `probNN.py` for it
  (per CLAUDE.md). Code-along problems (instantiate, link nodes by hand) are the
  exception: they get a starter-code `probNN.py` (see the top of this skill).
- **Shared classes go in the central repo-root `references/` package, NOT copied
  into each stub.** If problems share a class (`Node`, `Villager`, `Player`, …),
  add it to `references/` and have stubs and tests do `from references import Node`.
  See the "Central references" section.

## Central references

Shared classes live ONCE in a single repo-root `references/` package. Every set
imports from it; `pyproject.toml` has `pythonpath = ["."]` so it resolves anywhere:

```
references/
  __init__.py        # from .node import Node ; ... ; __all__ = ["Node", ...]
  node.py            # class Node: ...
  villager.py        # class Villager: ...
week-XX/day-XX/prob-set-XX/
  prob01.py          # from references import Node
  tests/
    test_prob01.py   # from references import Node
```

- One file per class (`node.py`, `villager.py`, `player.py`), `__init__.py` re-exports.
- If a class evolves across a set (later problems add a field), define the
  **superset** version so every problem's usage works.
- Stubs/tests import with `from references import ClassName` — NOT from a `probNN`
  module, and NOT a copy pasted into each file.
- Class-DEFINITION problems (the exercise is "write the class with method X") keep
  their own class in `probNN.py` — those aren't shared, they're the assignment.
- Give each class a distinct name across the whole repo (one `Node`, one `Villager`)
  since they now share a namespace.

## Then generate the tests

After `problem-set.typ` and the stubs are written, ALWAYS chain into the
`examples-to-tests` skill for the same prob-set(s) — invoke it via the Skill
tool (`skill: "examples-to-tests"`) with the prob-set path(s) as args. That
skill reads the examples you just wrote and produces `tests/` + `test_probNN.py`.
Do this automatically; don't wait for the user to ask. Skip only if the user
explicitly said "no tests" / "just the problem set".

## Rules

1. **Strip noise** — remove emoji, hints, raw `print()` calls used as examples, duplicate blank lines, broken formatting from copy-paste
2. **No hints section** — drop all `💡 Hint` and `✨ AI Hint` content entirely
3. **Normalize examples** — convert `print(func(args))` → `Output: result` format
4. **One file, all problems** — don't split into separate files unless user asks
5. **No difficulty** — never add a `**Difficulty:**` line, even if the source states one
6. **Keep param names** exactly as given, and **type-hint every param and the
   return** (see "Rules for stubs"). The function NAME is always `probNN`, whatever
   the problem calls it.
7. **Starter code** — if a problem asks to "add comments to existing code", include the full code block under a `== Starter Code` section
8. **Diagrams in Mermaid** — when a problem has a picture or describes a structure
   (a linked list with a cycle, a tree, a graph), draw it as a ```` ```mermaid ````
   block, not an image link or ASCII art. Put it inside the example it belongs to,
   above the `Input:/Output:` block. Use `flowchart LR` for linked lists (back edge
   for a cycle) and `flowchart TD` for trees and graphs:

   ```mermaid
   flowchart LR
       A["Mystic Falls"] --> B["Troll's Bridge"] --> C["Elven Arbor"] --> D["Fairy Glade"]
       D --> B
   ```

   Quote every node label (`A["..."]`) so apostrophes and spaces render.

## Common Mistakes

- Leaving raw `print(func(...))` calls instead of formatting as Input/Output examples
- Including hints — drop them always
- Forgetting the `---` horizontal rule between problems
- Writing file to wrong week/day directory — confirm with user if unsure
