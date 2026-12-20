import time

# Sample appointments
appointments = [
    {"patientId": 101, "urgency": 3, "arrivalTime": "10:30"},
    {"patientId": 102, "urgency": 1, "arrivalTime": "09:15"},
    {"patientId": 103, "urgency": 2, "arrivalTime": "08:45"},
    {"patientId": 104, "urgency": 1, "arrivalTime": "08:30"},
    {"patientId": 105, "urgency": 3, "arrivalTime": "09:00"}
]


# Selection Sort
def selection_sort(data):
    arr = data.copy()
    swaps = 0

    for i in range(len(arr)):
        min_index = i

        for j in range(i + 1, len(arr)):
            if (arr[j]["urgency"], arr[j]["arrivalTime"]) < (
                arr[min_index]["urgency"], arr[min_index]["arrivalTime"]
            ):
                min_index = j

        if min_index != i:
            arr[i], arr[min_index] = arr[min_index], arr[i]
            swaps += 1

    return arr, swaps


# Quick Sort
def quick_sort(data):
    arr = data.copy()
    swaps = [0]

    def sort(low, high):
        if low < high:
            pivot_index = partition(low, high)
            sort(low, pivot_index - 1)
            sort(pivot_index + 1, high)

    def partition(low, high):
        pivot = (arr[high]["urgency"], arr[high]["arrivalTime"])
        i = low - 1

        for j in range(low, high):
            current = (arr[j]["urgency"], arr[j]["arrivalTime"])

            if current <= pivot:
                i += 1
                if i != j:
                    arr[i], arr[j] = arr[j], arr[i]
                    swaps[0] += 1

        if i + 1 != high:
            arr[i + 1], arr[high] = arr[high], arr[i + 1]
            swaps[0] += 1

        return i + 1

    sort(0, len(arr) - 1)
    return arr, swaps[0]


# Selection Sort Execution
start = time.perf_counter()
selection_result, selection_swaps = selection_sort(appointments)
selection_time = time.perf_counter() - start


# Quick Sort Execution
start = time.perf_counter()
quick_result, quick_swaps = quick_sort(appointments)
quick_time = time.perf_counter() - start


#Results
print("--- Selection Sort ---")
for appointment in selection_result:
    print(appointment)

print("Number of Swaps:", selection_swaps)
print("Execution Time:", selection_time, "seconds")


print("\n--- Quick Sort ---")
for appointment in quick_result:
    print(appointment)

print("Number of Swaps:", quick_swaps)
print("Execution Time:", quick_time, "seconds")

