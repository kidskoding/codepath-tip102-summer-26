def prob04(venue1_schedule: dict[str, str], venue2_schedule: dict[str, str]) -> dict[str, str]:
    res = {} 

    for key, val in venue2_schedule.items():
        if key in venue1_schedule:
            res[key] = val

    return res
