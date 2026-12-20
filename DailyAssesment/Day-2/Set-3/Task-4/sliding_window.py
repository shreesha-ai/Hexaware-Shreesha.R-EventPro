
parcels = [120, 150, 180, 200, 100, 250, 300, 280, 160, 190, 210, 230]

window_size = 4

# Calculate First 4-Hour Window
window_sum = sum(parcels[:window_size])
max_sum = window_sum
max_start = 0

# Sliding Window
for i in range(window_size, len(parcels)):
    window_sum += parcels[i]
    window_sum -= parcels[i - window_size]

    if window_sum > max_sum:
        max_sum = window_sum
        max_start = i - window_size + 1

max_average = max_sum / window_size

print("Highest Average:", max_average)
print("Starting Hour:", max_start + 1)
print("Ending Hour:", max_start + window_size)
