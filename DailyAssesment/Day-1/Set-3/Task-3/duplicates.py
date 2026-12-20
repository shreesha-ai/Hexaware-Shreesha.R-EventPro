
# Sample appointment records
appointments = [
    {"patientId": 101, "slot": "09:00"},
    {"patientId": 102, "slot": "09:30"},
    {"patientId": 101, "slot": "09:00"},
    {"patientId": 103, "slot": "10:00"},
    {"patientId": 102, "slot": "11:00"},
    {"patientId": 104, "slot": "09:30"}
]


# Detect Double Bookings using Dictionary
def find_double_bookings(appointments):
    appointment_map = {}
    duplicates = []

    for appointment in appointments:

        key = (appointment["patientId"], appointment["slot"])

        if key in appointment_map:
            duplicates.append(appointment)
        else:
            appointment_map[key] = appointment

    return duplicates


# Execute Detection
duplicates = find_double_bookings(appointments)


#Results
print("--- Double Booking Detection ---")

if duplicates:
    for appointment in duplicates:
        print("Double Booking Found:", appointment)
else:
    print("No Double Bookings Found.")

print("Total Double Bookings:", len(duplicates))


