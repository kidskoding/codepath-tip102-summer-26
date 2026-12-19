def prob05(post: str) -> str:
    if not post:
        return ""

    st = []

    for ch in post:
        if st and abs(ord(st[-1]) - ord(ch)) == 32:
            st.pop()
        else:
            st.append(ch)

    return "".join(st)


print(prob05("poOost"))
