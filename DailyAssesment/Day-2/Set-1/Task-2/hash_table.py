
import time

# Hash Table using Chaining
class HashTable:
    def __init__(self, size):
        self.size = size
        self.table = [[] for i in range(size)]

    # Hash Function
    def hash_function(self, key):
        return key % self.size

    
    def insert(self, key, value):
        index = self.hash_function(key)
        self.table[index].append((key, value))

    
    def search(self, key):
        index = self.hash_function(key)

        for item in self.table[index]:
            if item[0] == key:
                return item[1]

        return None


# Create Hash Table
hash_table = HashTable(10)

# Demonstrate Collision
hash_table.insert(101, "Product A")
hash_table.insert(111, "Product B")

print("--- Hash Table with Chaining ---")
print("SKU 101:", hash_table.search(101))
print("SKU 111:", hash_table.search(111))
print("Collision: 101 and 111 are stored in the same bucket.")


skus = list(range(100001, 200001))

custom_table = HashTable(200003)

for sku in skus:
    custom_table.insert(sku, "Product " + str(sku))


# Insert into Built-in Dictionary
builtin_table = {}

for sku in skus:
    builtin_table[sku] = "Product " + str(sku)


target_sku = 150000

start = time.perf_counter()
custom_result = custom_table.search(target_sku)
custom_time = time.perf_counter() - start

start = time.perf_counter()
builtin_result = builtin_table.get(target_sku)
builtin_time = time.perf_counter() - start


#Results
print("\n--- SKU Lookup ---")
print("Custom Hash Table Result:", custom_result)
print("Built-in Dictionary Result:", builtin_result)

print("\n--- Lookup Time Comparison ---")
print("Custom Hash Table:", custom_time, "seconds")
print("Built-in Dictionary:", builtin_time, "seconds")
