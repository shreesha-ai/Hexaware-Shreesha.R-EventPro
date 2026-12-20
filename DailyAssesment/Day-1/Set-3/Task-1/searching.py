import time
import random

# Create 20,000 patient records
patients = []

for i in range(1, 20001):
    patients.append({
        "patientId": i,
        "patientName": "Patient" + str(i)
    })


# Linear Search
def linear_search(data, patient_id):
    for patient in data:
        if patient["patientId"] == patient_id:
            return patient
    return None


# Binary Search
def binary_search(data, patient_id):
    low = 0
    high = len(data) - 1

    while low <= high:
        mid = (low + high) // 2

        if data[mid]["patientId"] == patient_id:
            return data[mid]

        elif data[mid]["patientId"] < patient_id:
            low = mid + 1

        else:
            high = mid - 1

    return None


# Generate 1,000 patient ID lookups
search_ids = random.choices(range(1, 20001), k=1000)


#Linear Search Time
start = time.perf_counter()

for patient_id in search_ids:
    linear_search(patients, patient_id)

linear_time = time.perf_counter() - start


#Binary Search Time
start = time.perf_counter()

for patient_id in search_ids:
    binary_search(patients, patient_id)

binary_time = time.perf_counter() - start


#Results
print("Total Patient Records:", len(patients))
print("Total Lookups:", len(search_ids))

print("\n--- Search Performance ---")
print("Linear Search Time:", linear_time, "seconds")
print("Binary Search Time:", binary_time, "seconds")

