# prob06 without a dictionary!

def prob07(audiences: list[int]) -> int:
    sum = 0
    max_val = max(audiences)
    for audience in audiences:
        if audience == max_val:
            sum += audience

    return sum

