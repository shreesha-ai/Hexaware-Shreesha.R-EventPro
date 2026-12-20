
class HashTable:
    def __init__(self, size):
        self.size = size
        self.table = [[] for i in range(size)]

    # Hash Function
    def hash_function(self, key):
        return sum(ord(char) for char in key) % self.size

    # Insert Claim
    def insert(self, policy, date):
        policy = policy.replace(" ", "").lower()
        date = date.replace(" ", "").lower()

        key = policy + date
        index = self.hash_function(key)

        # Check Duplicate
        for existing_key in self.table[index]:
            if existing_key == key:
                return "Duplicate Claim"

        self.table[index].append(key)
        return "Claim Added"

    # Display Hash Table
    def display(self):
        for i in range(self.size):
            if self.table[i]:
                print("Bucket", i, ":", self.table[i])


# Create Hash Table
claims = HashTable(10)

print(claims.insert("POL123", "2026-12-10"))
print(claims.insert("POL456", "2026-12-11"))

print(claims.insert("pol 123", "2026-12-10"))

print(claims.insert("POL789", "2026-12-12"))

# Display Hash Table
print("\nHash Table:")
claims.display()
