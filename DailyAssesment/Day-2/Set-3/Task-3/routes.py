from collections import deque

graph = {
    "Coimbatore": ["Chennai", "Salem"],
    "Chennai": ["Coimbatore", "Vellore", "Madurai"],
    "Salem": ["Coimbatore", "Erode", "Bangalore"],
    "Erode": ["Salem", "Tiruppur"],
    "Tiruppur": ["Erode"],
    "Vellore": ["Chennai", "Bangalore"],
    "Madurai": ["Chennai", "Trichy"],
    "Trichy": ["Madurai"],
    "Bangalore": ["Salem", "Vellore"],
    "Hyderabad": []
}


# BFS - Shortest Route
def bfs_shortest_route(graph, start, end):
    queue = deque([[start]])
    visited = set()

    while queue:
        path = queue.popleft()
        hub = path[-1]

        if hub == end:
            return path

        if hub not in visited:
            visited.add(hub)

            for neighbour in graph[hub]:
                if neighbour not in visited:
                    queue.append(path + [neighbour])

    return None


# DFS
def dfs(graph, start, visited):
    visited.add(start)

    for neighbour in graph[start]:
        if neighbour not in visited:
            dfs(graph, neighbour, visited)

print("Shortest Route:")
route = bfs_shortest_route(graph, "Coimbatore", "Trichy")

if route:
    print(" -> ".join(route))
else:
    print("No route found")

visited = set()
dfs(graph, "Coimbatore", visited)

print("\nHubs Reachable from Central Depot:")
print(sorted(visited))
