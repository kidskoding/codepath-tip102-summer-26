from collections import Counter

def prob06(audiences: list[int]) -> int:
    # create a mapping of frequencies! 
    mapping = Counter(audiences)
    max_val = max(mapping)
    return max_val * mapping[max_val]

