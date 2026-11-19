def prob05(votes: dict[int, str]) -> str:
    freq = {}
    for artist in votes.values():
        freq[artist] = freq.get(artist, 0) + 1

    return max(freq, key=lambda k: freq[k])
