
const { MongoClient } = require("mongodb");

const uri = "mongodb://127.0.0.1:27017";

async function run() {
    const client = new MongoClient(uri);

    try {
        await client.connect();

        const db = client.db("BankBranchDB");

        // Recreate collection so the script can be run again
        await db.collection("customer_activity").drop().catch(() => {});

        await db.createCollection("customer_activity", {
            capped: true,
            size: 100000,
            max: 1000
        });

        const activity = db.collection("customer_activity");

        // Insert 20 customer activity documents
        await activity.insertMany([
            { customer_id: 101, activity_type: "login", details: "Mobile login", timestamp: new Date("2026-12-20T08:00:00Z") },
            { customer_id: 102, activity_type: "login", details: "Web login", timestamp: new Date("2026-12-20T08:05:00Z") },
            { customer_id: 101, activity_type: "transfer", details: "Money transfer", timestamp: new Date("2026-12-20T08:10:00Z") },
            { customer_id: 103, activity_type: "login", details: "Mobile login", timestamp: new Date("2026-12-20T08:15:00Z") },
            { customer_id: 101, activity_type: "login", details: "Web login", timestamp: new Date("2026-12-20T08:20:00Z") },
            { customer_id: 104, activity_type: "login", details: "Mobile login", timestamp: new Date("2026-12-20T08:25:00Z") },
            { customer_id: 101, activity_type: "login", details: "Mobile login", timestamp: new Date("2026-12-20T08:30:00Z") },
            { customer_id: 105, activity_type: "login", details: "Web login", timestamp: new Date("2026-12-20T08:35:00Z") },
            { customer_id: 102, activity_type: "transfer", details: "Account transfer", timestamp: new Date("2026-12-20T08:40:00Z") },
            { customer_id: 101, activity_type: "login", details: "Web login", timestamp: new Date("2026-12-20T08:45:00Z") },
            { customer_id: 106, activity_type: "login", details: "Mobile login", timestamp: new Date("2026-12-20T08:50:00Z") },
            { customer_id: 101, activity_type: "login", details: "Mobile login", timestamp: new Date("2026-12-20T08:55:00Z") },
            { customer_id: 103, activity_type: "balance_check", details: "Checked balance", timestamp: new Date("2026-12-20T09:00:00Z") },
            { customer_id: 107, activity_type: "login", details: "Web login", timestamp: new Date("2026-12-20T09:05:00Z") },
            { customer_id: 101, activity_type: "login", details: "Web login", timestamp: new Date("2026-12-20T09:10:00Z") },
            { customer_id: 108, activity_type: "login", details: "Mobile login", timestamp: new Date("2026-12-20T09:15:00Z") },
            { customer_id: 104, activity_type: "transfer", details: "Money transfer", timestamp: new Date("2026-12-20T09:20:00Z") },
            { customer_id: 109, activity_type: "login", details: "Web login", timestamp: new Date("2026-12-20T09:25:00Z") },
            { customer_id: 110, activity_type: "login", details: "Mobile login", timestamp: new Date("2026-12-20T09:30:00Z") },
            { customer_id: 102, activity_type: "login", details: "Mobile login", timestamp: new Date("2026-12-20T09:35:00Z") }
        ]);

        console.log("20 activity documents inserted.");

        // Display all activity documents
        console.log("All activity logs:");
        console.log(await activity.find().toArray());

        // Last five login events of customer 101
        console.log("Last five login events of customer 101:");

        const lastFiveLogins = await activity.find({
            customer_id: 101,
            activity_type: "login"
        })
        .sort({ timestamp: -1 })
        .limit(5)
        .toArray();

        console.log(lastFiveLogins);

    } catch (error) {
        console.error(error);
    } finally {
        await client.close();
    }
}

run();
