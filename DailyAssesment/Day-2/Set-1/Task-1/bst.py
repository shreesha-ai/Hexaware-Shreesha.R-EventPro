
class Node:
    def __init__(self, category):
        self.category = category
        self.left = None
        self.right = None


class BST:
    def __init__(self):
        self.root = None

    def insert(self, category):
        if self.root is None:
            self.root = Node(category)
        else:
            self._insert(self.root, category)

    def _insert(self, current, category):
        if category < current.category:
            if current.left is None:
                current.left = Node(category)
            else:
                self._insert(current.left, category)

        elif category > current.category:
            if current.right is None:
                current.right = Node(category)
            else:
                self._insert(current.right, category)

    def search(self, category):
        current = self.root

        while current is not None:
            if current.category == category:
                return True
            elif category < current.category:
                current = current.left
            else:
                current = current.right

        return False

    # Inorder Traversal
    def inorder(self, node):
        if node:
            self.inorder(node.left)
            print(node.category, end=" ")
            self.inorder(node.right)

    # Preorder Traversal
    def preorder(self, node):
        if node:
            print(node.category, end=" ")
            self.preorder(node.left)
            self.preorder(node.right)

    # Postorder Traversal
    def postorder(self, node):
        if node:
            self.postorder(node.left)
            self.postorder(node.right)
            print(node.category, end=" ")



tree = BST()

categories = [
    "Electronics",
    "Clothing",
    "Books",
    "Furniture",
    "Mobiles",
    "Laptops",
    "Shoes",
    "Watches",
    "Kitchen",
    "Sports",
    "Beauty",
    "Toys",
    "Groceries",
    "Jewellery",
    "Accessories"
]

# Insert categories
for category in categories:
    tree.insert(category)

# Search
print("Search Electronics:", tree.search("Electronics"))
print("Search Mobiles:", tree.search("Mobiles"))
print("Search Medicines:", tree.search("Medicines"))

# Display Traversals
print("\nInorder Traversal:")
tree.inorder(tree.root)

print("\n\nPreorder Traversal:")
tree.preorder(tree.root)

print("\n\nPostorder Traversal:")
tree.postorder(tree.root)

print()
