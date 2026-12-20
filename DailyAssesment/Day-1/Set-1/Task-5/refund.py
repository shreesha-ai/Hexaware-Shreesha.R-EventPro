
import time

denominations = [1, 3, 4]
amount = 6

# Greedy Algorithm
def greedy_refund(amount, coins):
    result = []
    
    for coin in sorted(coins, reverse=True):
        while amount >= coin:
            amount -= coin
            result.append(coin)
    
    return result


# Dynamic Programming
def dp_refund(amount, coins):
    dp = [float('inf')] * (amount + 1)
    dp[0] = 0

    for i in range(1, amount + 1):
        for coin in coins:
            if i >= coin:
                dp[i] = min(dp[i], dp[i - coin] + 1)

    if dp[amount] == float('inf'):
        return []

    result = []
    remaining = amount

    while remaining > 0:
        for coin in coins:
            if remaining >= coin and dp[remaining] == dp[remaining - coin] + 1:
                result.append(coin)
                remaining -= coin
                break

    return result


# Greedy Execution
start = time.perf_counter()
greedy_result = greedy_refund(amount, denominations)
greedy_time = time.perf_counter() - start

# DP Execution
start = time.perf_counter()
dp_result = dp_refund(amount, denominations)
dp_time = time.perf_counter() - start


print("Refund Amount:", amount)

print("\n--- Greedy Algorithm ---")
print("Coins Used:", greedy_result)
print("Number of Coins:", len(greedy_result))
print("Execution Time:", greedy_time, "seconds")

print("\n--- Dynamic Programming ---")
print("Coins Used:", dp_result)
print("Number of Coins:", len(dp_result))
print("Execution Time:", dp_time, "seconds")
