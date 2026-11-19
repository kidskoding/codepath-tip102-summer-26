import pytest
from prob08 import prob08, prob08_v2


CASES = [
    ([1, 2, 3, 1, 1, 3], 4),
    ([1, 1, 1, 1], 6),
    ([1, 2, 3], 0),
    ([], 0),
    ([7], 0),
    ([5, 5], 1),
    ([2, 2, 3, 3, 3], 4),
    ([-1, -1, 0, 0, -1], 4),
]


@pytest.mark.parametrize("popularity_scores, expected", CASES)
def test_prob08(popularity_scores, expected):
    assert prob08(popularity_scores) == expected


@pytest.mark.parametrize("popularity_scores, expected", CASES)
def test_prob08_v2(popularity_scores, expected):
    assert prob08_v2(popularity_scores) == expected


def test_prob08_v2_matches_prob08_on_large_input():
    scores = [i % 7 for i in range(1000)]
    assert prob08_v2(scores) == prob08(scores)
