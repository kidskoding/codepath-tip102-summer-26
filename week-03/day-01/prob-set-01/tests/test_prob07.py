import pytest
from prob07 import prob07


@pytest.mark.parametrize(
    "s, t, expected",
    [
        ("ab#c", "ad#c", True),
        ("ab##", "c#d#", True),
        ("a#c", "b", False),
        ("", "", True),  # both empty
        ("a#", "", True),  # left backspaces to empty
        ("###", "", True),  # backspacing empty stays empty
        ("a", "", False),  # non-empty vs empty
        ("a##c", "#a#c", True),
        ("abc", "abc", True),
        ("abc", "abd", False),
        ("a#b", "b", True),
        ("xy#z", "xzz#", True),
        ("bxj##tw", "bxo#j##tw", True),
        ("bbbextm", "bbb#extm", False),
        ("nzp#o#g", "b#nzp#o#g", True),
        ("y#fo##f", "y#f#o##f", True),
    ],
)
def test_prob07(s, t, expected):
    assert prob07(s, t) == expected
