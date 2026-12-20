
import csv
from datetime import datetime
from decimal import Decimal
import time

#Load orders from CSV
orders = []

with open("../Task-1/orders.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        orders.append(row)

print("Total orders loaded:", len(orders))


#Detect duplicates using Dictionary
def find_duplicates(orders):

    order_map = {}
    duplicates = []

    for order in orders:

        customer_id = order["customerId"]
        amount = Decimal(order["amount"])

        created_at = datetime.strptime(
            order["createdAt"], "%Y-%m-%d %H:%M:%S"
        )

        # Remove seconds to get the same minute
        minute = created_at.replace(second=0, microsecond=0)

        # Create a unique key
        key = (customer_id, amount, minute)

        if key in order_map:
            duplicates.append((order_map[key], order))
        else:
            order_map[key] = order

    return duplicates


#Benchmark duplicate detection
start = time.perf_counter()

duplicate_orders = find_duplicates(orders)

end = time.perf_counter()

#Results
print("\n--- Duplicate Order Detection ---")

if duplicate_orders:
    for first, second in duplicate_orders:
        print("Duplicate Orders Found:")
        print("Order 1:", first)
        print("Order 2:", second)
        print()
else:
    print("No duplicate orders found.")

print("Total duplicate pairs:", len(duplicate_orders))

print("\nExecution Time:", end - start, "seconds")
