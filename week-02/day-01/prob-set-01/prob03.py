def prob03(ticket_sales: dict[str, int]) -> int:
    sum = 0
    for x in ticket_sales.values():
        sum += x

    return sum

