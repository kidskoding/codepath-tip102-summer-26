def prob07(draft1: str, draft2: str) -> bool:
    st_a = []
    st_b = []

    def helper(s: str, st: list[str]) -> list[str]:
        for ch in s:
            if ch == "#":
                if st:
                    st.pop()
            else:
                st.append(ch)

        return st

    return helper(draft1, st_a) == helper(draft2, st_b)
