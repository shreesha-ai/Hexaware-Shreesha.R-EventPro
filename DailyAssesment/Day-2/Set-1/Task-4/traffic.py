
# Requests per minute for 24 hours (1440 minutes)
requests = [10] * 1440

# Sample high-traffic period
for i in range(600, 780):
    requests[i] = 50

for i in range(780, 900):
    requests[i] = 30


# Sliding Window
window_size = 180  # 3 hours = 180 minutes

# Calculate the first 3-hour window
window_sum = sum(requests[:window_size])
max_requests = window_sum
max_start = 0

# Slide the window
for i in range(window_size, len(requests)):
    window_sum += requests[i]
    window_sum -= requests[i - window_size]

    if window_sum > max_requests:
        max_requests = window_sum
        max_start = i - window_size + 1


#Result
start_hour = max_start // 60
end_hour = (max_start + window_size) // 60

print("Busiest 3-hour Window:")
print("Start Hour:", start_hour)
print("End Hour:", end_hour)
print("Total Requests:", max_requests)
