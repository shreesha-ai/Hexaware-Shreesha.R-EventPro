
from collections import deque

# Directed Graph
graph = {
    "registration": ["assessment"],
    "assessment": ["surveyor"],
    "surveyor": ["settlement", "assessment"],
    "settlement": []
}


# BFS - Shortest Path
def bfs_shortest_path(graph, start, end):
    queue = deque([[start]])
    visited = set()

    while queue:
        path = queue.popleft()
        node = path[-1]

        if node == end:
            return path

        if node not in visited:
            visited.add(node)

            for neighbour in graph[node]:
                if neighbour not in visited:
                    new_path = path + [neighbour]
                    queue.append(new_path)

    return None


# DFS - Detect Loop
def detect_cycle(graph):
    visited = set()
    recursion_stack = set()

    def dfs(node):
        visited.add(node)
        recursion_stack.add(node)

        for neighbour in graph[node]:
            if neighbour not in visited:
                if dfs(neighbour):
                    return True

            elif neighbour in recursion_stack:
                return True

        recursion_stack.remove(node)
        return False

    for node in graph:
        if node not in visited:
            if dfs(node):
                return True

    return False


# Find Shortest Path
print("Shortest Path:")
path = bfs_shortest_path(graph, "registration", "settlement")

if path:
    print(" -> ".join(path))
else:
    print("No path found")


# Detect Cycle
print("\nCycle Detection:")
if detect_cycle(graph):
    print("Circular dependency detected")
else:
    print("No circular dependency")

