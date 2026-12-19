from collections import deque


def prob06(post: str) -> str:
    words = post.split()
    reversed_words = []

    for word in words:
        char_queue = deque(word)
        print(char_queue)

        reversed_word = ""
        while char_queue:
            reversed_word += char_queue.pop()

        reversed_words.append(reversed_word)

    return " ".join(reversed_words)
