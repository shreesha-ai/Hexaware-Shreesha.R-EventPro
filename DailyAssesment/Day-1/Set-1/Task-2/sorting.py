
import csv
import time

#Load 10,000 orders from Task-1 CSV
orders = []

with open("../Task-1/orders.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        row["orderId"] = int(row["orderId"])
        row["customerId"] = int(row["customerId"])
        row["amount"] = float(row["amount"])
        orders.append(row)

orders = orders[:10000]

print("Total orders loaded:", len(orders))


#Bubble Sort
def bubble_sort(data):
    arr = data.copy()
    n = len(arr)

    for i in range(n - 1):
        for j in range(n - i - 1):

            if arr[j]["amount"] < arr[j + 1]["amount"]:
                arr[j], arr[j + 1] = arr[j + 1], arr[j]

    return arr


#Merge Sort
def merge_sort(data):
    arr = data.copy()
    n = len(arr)
    width = 1
    pass_number = 1

    while width < n:
        temp = []

        for i in range(0, n, 2 * width):
            left = arr[i:i + width]
            right = arr[i + width:i + 2 * width]

            x = 0
            y = 0

            while x < len(left) and y < len(right):

                if left[x]["amount"] >= right[y]["amount"]:
                    temp.append(left[x])
                    x += 1
                else:
                    temp.append(right[y])
                    y += 1

            temp.extend(left[x:])
            temp.extend(right[y:])

        arr = temp

        if pass_number <= 3:
            print("Merge Sort Pass", pass_number,
                  ":", [item["amount"] for item in arr[:5]])

        width = width * 2
        pass_number += 1

    return arr


#Benchmark Bubble Sort
start = time.perf_counter()
bubble_result = bubble_sort(orders)
bubble_time = time.perf_counter() - start


#Benchmark Merge Sort
start = time.perf_counter()
merge_result = merge_sort(orders)
merge_time = time.perf_counter() - start


#Benchmark Built-in Sort
start = time.perf_counter()

builtin_result = sorted(
    orders,
    key=lambda x: x["amount"],
    reverse=True
)

builtin_time = time.perf_counter() - start


#Results
print("\n--- Sorting Results ---")

print("Bubble Sort:", [x["amount"] for x in bubble_result[:5]])
print("Merge Sort:", [x["amount"] for x in merge_result[:5]])
print("Built-in Sort:", [x["amount"] for x in builtin_result[:5]])

print("\n--- Execution Times ---")
print("Bubble Sort:", bubble_time, "seconds")
print("Merge Sort:", merge_time, "seconds")
print("Built-in Sort:", builtin_time, "seconds")


