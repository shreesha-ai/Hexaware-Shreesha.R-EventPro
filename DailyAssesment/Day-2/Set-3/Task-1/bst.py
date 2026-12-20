
class Node:
    def __init__(self, hub_code):
        self.hub_code = hub_code
        self.left = None
        self.right = None


class BST:
    def __init__(self):
        self.root = None

    def insert(self, hub_code):
        if self.root is None:
            self.root = Node(hub_code)
        else:
            self._insert(self.root, hub_code)

    def _insert(self, current, hub_code):
        if hub_code < current.hub_code:
            if current.left is None:
                current.left = Node(hub_code)
            else:
                self._insert(current.left, hub_code)

        elif hub_code > current.hub_code:
            if current.right is None:
                current.right = Node(hub_code)
            else:
                self._insert(current.right, hub_code)

    def search(self, hub_code):
        current = self.root

        while current is not None:
            if current.hub_code == hub_code:
                return True
            elif hub_code < current.hub_code:
                current = current.left
            else:
                current = current.right

        return False

    # Calculate Height
    def height(self, node):
        if node is None:
            return 0

        left_height = self.height(node.left)
        right_height = self.height(node.right)

        return 1 + max(left_height, right_height)

tree = BST()

hub_codes = [50, 30, 70, 20, 40, 60, 80]

for code in hub_codes:
    tree.insert(code)

print("Search 50:", tree.search(50))
print("Search 90:", tree.search(90))

print("BST Height:", tree.height(tree.root))

sorted_tree = BST()

sorted_codes = [10, 20, 30, 40, 50]

for code in sorted_codes:
    sorted_tree.insert(code)

print("Height with Sorted Input:", sorted_tree.height(sorted_tree.root))
