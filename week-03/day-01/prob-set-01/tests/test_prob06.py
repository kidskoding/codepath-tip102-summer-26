import pytest
from prob06 import prob06


@pytest.mark.parametrize(
    "post, expected",
    [
        (
            "Boost your engagement with these tips",
            "tsooB ruoy tnemegagne htiw eseht spit",
        ),
        ("Check out my latest vlog", "kcehC tuo ym tsetal golv"),
        ("", ""),  # empty post
        ("a", "a"),  # single character
        ("hello", "olleh"),  # single word
        ("Hi there", "iH ereht"),  # capitals stay where they land
        ("racecar level", "racecar level"),  # palindromes unchanged
    ],
)
def test_prob06(post, expected):
    assert prob06(post) == expected
