
orders = [10, 20, 30, 40, 50, 60, 70, 80]

target = 90

# Two Pointers
left = 0
right = len(orders) - 1

print("Pairs with sum", target, ":")

while left < right:
    total = orders[left] + orders[right]

    if total == target:
        print(orders[left], "+", orders[right], "=", target)
        left += 1
        right -= 1

    elif total < target:
        left += 1

    else:
        right -= 1
