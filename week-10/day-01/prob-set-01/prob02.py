def prob02(flights):
    mappings = {}
    for i, x in enumerate(flights):
        mappings[i] = x

    for key in mappings:
        lst = mappings[key]
        for x in lst:
            if key not in mappings[x]:
                return False

    return True

