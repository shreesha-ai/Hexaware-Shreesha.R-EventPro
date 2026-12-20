
claims = [80, 120, 150, 130, 90, 110, 140, 160, 170, 95, 105, 115]

threshold = 100

# Sliding Window
max_count = 0
current_count = 0
start_day = 0
best_start = 0

for i in range(len(claims)):
    if claims[i] > threshold:
        current_count += 1
    else:
        current_count = 0
        start_day = i + 1

    if current_count > max_count:
        max_count = current_count
        best_start = start_day

#Result
print("Longest Consecutive Run:", max_count, "days")

if max_count > 0:
    print("Starting Day:", best_start + 1)
    print("Ending Day:", best_start + max_count)
else:
    print("No days exceeded 100 claims.")

