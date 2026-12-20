transactions = [2500, 1500, 4500, 800, 3200, 6000, 1200, 900]

# Brute Force Method
def brute_force(data):
    minimum = data[0]
    maximum = data[0]

    for amount in data:
        if amount < minimum:
            minimum = amount

        if amount > maximum:
            maximum = amount

    return minimum, maximum


# Divide and Conquer Method
def divide_conquer(data, low, high):

    if low == high:
        return data[low], data[low]

    if high == low + 1:
        if data[low] < data[high]:
            return data[low], data[high]
        else:
            return data[high], data[low]

    mid = (low + high) // 2

    left_min, left_max = divide_conquer(data, low, mid)
    right_min, right_max = divide_conquer(data, mid + 1, high)

    # Combine the results
    minimum = min(left_min, right_min)
    maximum = max(left_max, right_max)

    return minimum, maximum


# Brute Force Result
brute_min, brute_max = brute_force(transactions)

# Divide and Conquer Result
dc_min, dc_max = divide_conquer(
    transactions, 0, len(transactions) - 1
)


#Results
print("Transaction Amounts:", transactions)

print("\n--- Brute Force Method ---")
print("Lowest Amount:", brute_min)
print("Highest Amount:", brute_max)

print("\n--- Divide and Conquer Method ---")
print("Lowest Amount:", dc_min)
print("Highest Amount:", dc_max)

