
# Parcel Tracking using Hash Map
tracking = {}

def scan_parcel(tracking_number, hub):
    if tracking_number not in tracking:
        tracking[tracking_number] = set()

    if hub in tracking[tracking_number]:
        print("Duplicate Scan:", tracking_number, "at", hub)
    else:
        tracking[tracking_number].add(hub)
        print("Scan Recorded:", tracking_number, "at", hub)

#Sample
scan_parcel("P101", "Coimbatore")
scan_parcel("P102", "Chennai")
scan_parcel("P101", "Coimbatore")
scan_parcel("P101", "Bangalore")
scan_parcel("P102", "Chennai")

print("\nParcel Tracking Details:")

for parcel, hubs in tracking.items():
    print(parcel, ":", hubs)
