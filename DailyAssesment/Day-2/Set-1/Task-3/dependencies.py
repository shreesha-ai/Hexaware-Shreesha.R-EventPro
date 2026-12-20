
from collections import deque

# Graph Representation
graph = {
    "cart": ["pricing"],
    "pricing": ["inventory"],
    "inventory": [],
    "payment": ["inventory"],
    "shipping": ["payment"]
}


# BFS - Topological Sorting
def bfs_topological_sort(graph):
    indegree = {node: 0 for node in graph}

    for node in graph:
        for neighbour in graph[node]:
            indegree[neighbour] += 1

    queue = deque()

    for node in indegree:
        if indegree[node] == 0:
            queue.append(node)

    order = []

    while queue:
        node = queue.popleft()
        order.append(node)

        for neighbour in graph[node]:
            indegree[neighbour] -= 1

            if indegree[neighbour] == 0:
                queue.append(neighbour)

    if len(order) != len(graph):
        print("Circular dependency detected!")
    else:
        print("BFS Deployment Order:", order)


# DFS - Topological Sorting
def dfs_topological_sort(graph):
    visited = set()
    recursion_stack = set()
    order = []

    def dfs(node):
        if node in recursion_stack:
            return False

        if node in visited:
            return True

        visited.add(node)
        recursion_stack.add(node)

        for neighbour in graph[node]:
            if not dfs(neighbour):
                return False

        recursion_stack.remove(node)
        order.append(node)
        return True

    for node in graph:
        if node not in visited:
            if not dfs(node):
                print("Circular dependency detected!")
                return

    print("DFS Deployment Order:", order)


# Check Dependencies
print("--- Valid Deployment Order ---")
bfs_topological_sort(graph)
dfs_topological_sort(graph)


# Graph with Circular Dependency
cyclic_graph = {
    "cart": ["pricing"],
    "pricing": ["inventory"],
    "inventory": ["cart"]
}

print("\n--- Circular Dependency Check ---")
bfs_topological_sort(cyclic_graph)
dfs_topological_sort(cyclic_graph)
