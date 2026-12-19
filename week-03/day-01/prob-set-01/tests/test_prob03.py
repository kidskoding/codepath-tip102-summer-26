import pytest
from prob03 import prob03


@pytest.mark.parametrize(
    "title, expected",
    [
        ("A Santa at NASA", True),
        ("Social Media", False),
        ("", True),  # empty reads same both ways
        ("x", True),  # single character
        ("No lemon, no melon", True),  # ignores case/punct
        ("Racecar", True),
        ("aa", True),
        ("ab", False),
        ("abca", False),
        ("hello", False),
        ("Was it a car or a cat I saw?", True),
        ("Madam, in Eden, I'm Adam", True),
        ("!!!", True),
    ],
)
def test_prob03(title, expected):
    assert prob03(title) == expected
