import csv
import time

#Load orders from CSV
orders = []

with open("orders.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        row["orderId"] = int(row["orderId"])
        row["customerId"] = int(row["customerId"])
        row["amount"] = float(row["amount"])
        orders.append(row)

print("Total orders loaded:", len(orders))


#Linear Search
def linear_search(orders, target):
    for order in orders:
        if order["orderId"] == target:
            return order

    return None


#Binary Search
def binary_search(orders, target):
    low = 0
    high = len(orders) - 1

    while low <= high:
        mid = (low + high) // 2

        if orders[mid]["orderId"] == target:
            return orders[mid]

        elif orders[mid]["orderId"] < target:
            low = mid + 1

        else:
            high = mid - 1

    return None

target = 35000

#Benchmark Linear Search
start = time.perf_counter()

result1 = linear_search(orders, target)

linear_time = time.perf_counter() - start


#Sort orders for Binary Search
sorted_orders = sorted(orders, key=lambda x: x["orderId"])


#Benchmark Binary Search
start = time.perf_counter()

result2 = binary_search(sorted_orders, target)

binary_time = time.perf_counter() - start


#Linear Search Result
print("\n--- Linear Search ---")
print("Order Found:", result1)
print("Execution Time:", linear_time, "seconds")


#Binary Search Result
print("\n--- Binary Search ---")
print("Order Found:", result2)
print("Execution Time:", binary_time, "seconds")


#Comparison
print("\n--- Performance Comparison ---")
print("Linear Search Time:", linear_time)
print("Binary Search Time:", binary_time)

if linear_time > binary_time:
    print("Binary Search is faster.")
else:
    print("Linear Search is faster.")
