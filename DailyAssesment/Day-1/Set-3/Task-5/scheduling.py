
# Appointment details: patient, start time, end time

appointments = [
    {"patient": "Patient 101", "start": 9, "end": 11},
    {"patient": "Patient 102", "start": 11, "end": 13},
    {"patient": "Patient 103", "start": 10, "end": 11},
    {"patient": "Patient 104", "start": 13, "end": 14},
    {"patient": "Patient 105", "start": 10, "end": 12}
]


# Dynamic Programming
def dynamic_programming(data):
    # Sort appointments by ending time
    data = sorted(data, key=lambda x: x["end"])

    n = len(data)
    dp = [0] * n

    for i in range(n):
        # Include current appointment
        include = 1

        for j in range(i - 1, -1, -1):
            if data[j]["end"] <= data[i]["start"]:
                include += dp[j]
                break

        # Exclude current appointment
        exclude = dp[i - 1] if i > 0 else 0

        dp[i] = max(include, exclude)

    return dp[n - 1]


# Greedy Algorithm
def greedy_algorithm(data):
    data = sorted(data, key=lambda x: x["end"])

    selected = []
    last_end = 0

    for appointment in data:
        if appointment["start"] >= last_end:
            selected.append(appointment)
            last_end = appointment["end"]

    return selected


# Execute Dynamic Programming
dp_result = dynamic_programming(appointments)

# Execute Greedy Algorithm
greedy_result = greedy_algorithm(appointments)


#Results
print("--- Dynamic Programming ---")
print("Maximum Appointments:", dp_result)

print("\n--- Greedy Algorithm ---")
print("Selected Appointments:")

for appointment in greedy_result:
    print(appointment)

print("Maximum Appointments:", len(greedy_result))
