import pytest
from prob04 import prob04


@pytest.mark.parametrize(
    "nums, expected",
    [
        ([-4, -1, 0, 3, 10], [0, 1, 9, 16, 100]),
        ([-7, -3, 2, 3, 11], [4, 9, 9, 49, 121]),
        ([], []),  # empty input
        ([5], [25]),  # single positive
        ([-3], [9]),  # single negative
        ([-5, -3, -2, -1], [1, 4, 9, 25]),
        ([1, 2, 3], [1, 4, 9]),
        ([0], [0]),
        ([-2, -2, 2, 2], [4, 4, 4, 4]),
        ([-1, 0, 1], [0, 1, 1]),
        ([0, 0, 0], [0, 0, 0]),
    ],
)
def test_prob04(nums, expected):
    assert prob04(nums) == expected
