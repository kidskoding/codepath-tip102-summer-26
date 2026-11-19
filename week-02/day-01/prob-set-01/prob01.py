def prob01(artists: list[str], set_times: list[str]) -> dict[str, str]:
    mapping = {}
    for i, artist in enumerate(artists):
        mapping[artist] = set_times[i]

    return mapping

