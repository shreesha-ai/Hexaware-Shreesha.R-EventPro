
from datetime import datetime

# Sample bank transactions
transactions = [
    {
        "transactionId": 101,
        "account": "ACC101",
        "amount": 2500,
        "merchant": "Amazon",
        "timestamp": "2026-12-19 10:30:00"
    },
    {
        "transactionId": 102,
        "account": "ACC101",
        "amount": 2500,
        "merchant": "Amazon",
        "timestamp": "2026-12-19 10:30:45"
    },
    {
        "transactionId": 103,
        "account": "ACC102",
        "amount": 1500,
        "merchant": "Flipkart",
        "timestamp": "2026-12-19 10:31:00"
    },
    {
        "transactionId": 104,
        "account": "ACC101",
        "amount": 2500,
        "merchant": "Amazon",
        "timestamp": "2026-12-19 10:32:00"
    }
]


# Duplicate Detection
def find_duplicates(transactions):
    transaction_map = {}
    duplicates = []

    for transaction in transactions:

        key = (
            transaction["account"],
            transaction["amount"],
            transaction["merchant"]
        )

        current_time = datetime.strptime(
            transaction["timestamp"], "%Y-%m-%d %H:%M:%S"
        )

        if key in transaction_map:

            previous_transaction = transaction_map[key]

            previous_time = datetime.strptime(
                previous_transaction["timestamp"],
                "%Y-%m-%d %H:%M:%S"
            )

            difference = abs((current_time - previous_time).total_seconds())

            if difference <= 60:
                duplicates.append(
                    (previous_transaction, transaction)
                )

        transaction_map[key] = transaction

    return duplicates


# Execute Duplicate Detection
duplicate_transactions = find_duplicates(transactions)

print("--- Duplicate Transaction Detection ---")

if duplicate_transactions:
    for first, second in duplicate_transactions:
        print("\nDuplicate Transactions Found:")
        print("Transaction 1:", first)
        print("Transaction 2:", second)
else:
    print("No duplicate transactions found.")

print("\nTotal Duplicate Pairs:", len(duplicate_transactions))

