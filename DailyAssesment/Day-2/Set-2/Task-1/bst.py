
class Node:
    def __init__(self, claim_id):
        self.claim_id = claim_id
        self.left = None
        self.right = None


class BST:
    def __init__(self):
        self.root = None

    # Insert Claim ID
    def insert(self, claim_id):
        if self.root is None:
            self.root = Node(claim_id)
        else:
            self._insert(self.root, claim_id)

    def _insert(self, current, claim_id):
        if claim_id < current.claim_id:
            if current.left is None:
                current.left = Node(claim_id)
            else:
                self._insert(current.left, claim_id)

        elif claim_id > current.claim_id:
            if current.right is None:
                current.right = Node(claim_id)
            else:
                self._insert(current.right, claim_id)

    # Search Claim ID
    def search(self, claim_id):
        current = self.root

        while current is not None:
            if current.claim_id == claim_id:
                return True
            elif claim_id < current.claim_id:
                current = current.left
            else:
                current = current.right

        return False

    # Inorder Traversal
    def inorder(self, node):
        if node:
            self.inorder(node.left)
            print(node.claim_id, end=" ")
            self.inorder(node.right)

    # Preorder Traversal
    def preorder(self, node):
        if node:
            print(node.claim_id, end=" ")
            self.preorder(node.left)
            self.preorder(node.right)

    # Postorder Traversal
    def postorder(self, node):
        if node:
            self.postorder(node.left)
            self.postorder(node.right)
            print(node.claim_id, end=" ")


# Create BST
tree = BST()

# Sample Claim IDs
claim_ids = [105, 102, 108, 101, 104, 107, 110]

# Insert Claim IDs
for claim_id in claim_ids:
    tree.insert(claim_id)

# Insert Duplicate
tree.insert(105)

# Search Claims
print("Search 105:", tree.search(105))
print("Search 120:", tree.search(120))

# Display Traversals
print("\nInorder Traversal:")
tree.inorder(tree.root)

print("\n\nPreorder Traversal:")
tree.preorder(tree.root)

print("\n\nPostorder Traversal:")
tree.postorder(tree.root)

