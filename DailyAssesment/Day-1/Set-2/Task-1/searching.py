transaction_ids = list(range(100001, 200001))

# Linear Search
def linear_search(data, target):
    comparisons = 0

    for transaction_id in data:
        comparisons += 1

        if transaction_id == target:
            return comparisons

    return comparisons


# Binary Search
def binary_search(data, target):
    low = 0
    high = len(data) - 1
    comparisons = 0

    while low <= high:
        mid = (low + high) // 2
        comparisons += 1

        if data[mid] == target:
            return comparisons

        elif data[mid] < target:
            low = mid + 1

        else:
            high = mid - 1

    return comparisons

n = len(transaction_ids)

# Linear Search Comparisons
linear_best = linear_search(transaction_ids, transaction_ids[0])
linear_average = (n + 1) / 2
linear_worst = linear_search(transaction_ids, transaction_ids[-1])

# Binary Search Comparisons
binary_best = binary_search(transaction_ids, transaction_ids[n // 2])

binary_total = 0

for transaction_id in transaction_ids:
    binary_total += binary_search(transaction_ids, transaction_id)

binary_average = binary_total / n

binary_worst = max(
    binary_search(transaction_ids, transaction_id)
    for transaction_id in transaction_ids
)


#Results
print("Total Transaction IDs:", n)

print("\n--- Linear Search ---")
print("Best Case Comparisons:", linear_best)
print("Average Case Comparisons:", linear_average)
print("Worst Case Comparisons:", linear_worst)

print("\n--- Binary Search ---")
print("Best Case Comparisons:", binary_best)
print("Average Case Comparisons:", binary_average)
print("Worst Case Comparisons:", binary_worst)


# Complexity
print("\n--- Time Complexity ---")
print("Linear Search: O(n)")
print("Binary Search: O(log n)")

