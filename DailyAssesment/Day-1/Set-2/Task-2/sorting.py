
from datetime import datetime
import time

# Sample customer transactions
transactions = [
    {"transactionId": 101, "amount": 2500, "postingDate": "2026-12-19 10:30:00"},
    {"transactionId": 102, "amount": 1500, "postingDate": "2026-12-19 09:15:00"},
    {"transactionId": 103, "amount": 3000, "postingDate": "2026-12-19 10:30:00"},
    {"transactionId": 104, "amount": 500, "postingDate": "2026-12-19 08:45:00"},
    {"transactionId": 105, "amount": 4000, "postingDate": "2026-12-19 11:00:00"}
]


# Insertion Sort
def insertion_sort(data):
    arr = data.copy()

    for i in range(1, len(arr)):
        key = arr[i]
        j = i - 1

        while j >= 0 and arr[j]["postingDate"] > key["postingDate"]:
            arr[j + 1] = arr[j]
            j -= 1

        arr[j + 1] = key

    return arr


# Merge Sort
def merge_sort(data):
    if len(data) <= 1:
        return data

    mid = len(data) // 2

    left = merge_sort(data[:mid])
    right = merge_sort(data[mid:])

    return merge(left, right)


# Merge Function
def merge(left, right):
    result = []
    i = 0
    j = 0

    while i < len(left) and j < len(right):
        if left[i]["postingDate"] <= right[j]["postingDate"]:
            result.append(left[i])
            i += 1
        else:
            result.append(right[j])
            j += 1

    result.extend(left[i:])
    result.extend(right[j:])

    return result


# Insertion Sort Execution
start = time.perf_counter()
insertion_result = insertion_sort(transactions)
insertion_time = time.perf_counter() - start


# Merge Sort Execution
start = time.perf_counter()
merge_result = merge_sort(transactions)
merge_time = time.perf_counter() - start


# Display Original Transactions
print("--- Original Transactions ---")
for transaction in transactions:
    print(transaction)


# Display Insertion Sort Result
print("\n--- Insertion Sort Result ---")
for transaction in insertion_result:
    print(transaction)


# Display Merge Sort Result
print("\n--- Merge Sort Result ---")
for transaction in merge_result:
    print(transaction)


# Execution Times
print("\n--- Execution Time ---")
print("Insertion Sort:", insertion_time, "seconds")
print("Merge Sort:", merge_time, "seconds")

