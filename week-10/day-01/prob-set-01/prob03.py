from collections import defaultdict
def prob03(flights, source):
    graph = defaultdict(list)
    for i in range(len(flights)):
        for j in range(len(flights)):
            graph[i].append(j)

    return graph[source].values()
