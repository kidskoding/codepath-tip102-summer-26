def prob09(s: list[str], t: list[str]) -> int:
    total = 0
    positions = {} 
    for index, name in enumerate(t):
        positions[name] = index; 
