
const { MongoClient } = require("mongodb");

const uri = "mongodb://localhost:27017";

async function watchFraudAlerts() {
    const client = new MongoClient(uri);

    try {
        await client.connect();

        console.log("Connected to MongoDB");

        const database = client.db("BankBalanceGuardDB");

        const fraudAlerts = database.collection("fraud_alerts");

        const changeStream = fraudAlerts.watch([
            {
                $match: {
                    operationType: "insert"
                }
            }
        ]);

        console.log("Watching for new fraud alerts...");

        changeStream.on("change", (change) => {
            console.log("\nNew Fraud Alert Detected!");

            console.log(
                "Alert ID:",
                change.fullDocument._id
            );

            console.log(
                "Account ID:",
                change.fullDocument.account_id
            );

            console.log(
                "Alert Type:",
                change.fullDocument.alert_type
            );

            console.log(
                "Description:",
                change.fullDocument.description
            );

            console.log(
                "Alert Time:",
                change.fullDocument.alert_time
            );
        });

        changeStream.on("error", (error) => {
            console.error("Change Stream Error:", error);
        });

    } catch (error) {
        console.error("Error:", error);
    }
}

watchFraudAlerts();
