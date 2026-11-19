from collections import Counter

def prob08(popularity_scores: list[int]) -> int:
    freq = Counter(popularity_scores)
    total = 0
    for val in freq.values():
        total += val * (val - 1) // 2

    return total

# single pass: interview style
def prob08_v2(popularity_scores: list[int]) -> int:
    seen = {}
    total = 0

    for score in popularity_scores:
        if score not in seen:
            seen[score] = 1 
        else:
            total += seen[score]
            seen[score] += 1

    return total

