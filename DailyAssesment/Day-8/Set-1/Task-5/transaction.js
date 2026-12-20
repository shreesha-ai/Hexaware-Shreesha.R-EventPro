use("BankTransferDB");

db.accounts.updateOne(
    { account_id: 101 },
    {
        $setOnInsert: {
            account_id: 101,
            account_holder: "Arun",
            balance: 12000,
            account_status: "Active"
        }
    },
    { upsert: true }
);

db.accounts.updateOne(
    { account_id: 102 },
    {
        $setOnInsert: {
            account_id: 102,
            account_holder: "Priya",
            balance: 9000,
            account_status: "Active"
        }
    },
    { upsert: true }
);

const session = db.getMongo().startSession();

try {
    session.withTransaction(() => {
        const bankDB = session.getDatabase("BankTransferDB");

        const sender = bankDB.accounts.findOne({
            account_id: 101
        });

        const receiver = bankDB.accounts.findOne({
            account_id: 102
        });

        if (!sender || !receiver) {
            throw new Error("Account not found");
        }

        if (sender.account_status !== "Active" ||
            receiver.account_status !== "Active") {
            throw new Error("Account is not active");
        }

        if (sender.balance < 2000) {
            throw new Error("Insufficient balance");
        }

        const debit = bankDB.accounts.updateOne(
            { account_id: 101, balance: { $gte: 2000 } },
            { $inc: { balance: -2000 } }
        );

        if (debit.modifiedCount !== 1) {
            throw new Error("Debit failed");
        }

        const credit = bankDB.accounts.updateOne(
            { account_id: 102, account_status: "Active" },
            { $inc: { balance: 2000 } }
        );

        if (credit.modifiedCount !== 1) {
            throw new Error("Credit failed");
        }

        bankDB.transactions.insertMany([
            {
                account_id: 101,
                transaction_type: "Debit",
                amount: 2000,
                description: "Funds transfer"
            },
            {
                account_id: 102,
                transaction_type: "Credit",
                amount: 2000,
                description: "Funds transfer"
            }
        ]);
    });

    print("Transfer completed successfully");

} catch (error) {
    print("Transfer failed: " + error.message);

} finally {
    session.endSession();
}

use("BankTransferDB");

db.accounts.find();
db.transactions.find();