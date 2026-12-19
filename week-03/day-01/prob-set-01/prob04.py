def prob04(engagements: list[int]) -> list[int]:
    n = len(engagements)
    res = [0] * n
    left, right = 0, n - 1
    position = n - 1

    while left <= right:
        left_square = engagements[left] ** 2
        right_square = engagements[right] ** 2

        if left_square > right_square:
            res[position] = left_square
            left += 1
        else:
            res[position] = right_square
            right -= 1

        position -= 1
    return res
