
const { MongoClient } = require("mongodb");

const uri = "mongodb://localhost:27017";

async function watchWardAlerts() {
    const client = new MongoClient(uri);

    try {
        await client.connect();

        console.log("Connected to MongoDB");

        const database = client.db("HospitalBedControlDB");

        const wardAlerts = database.collection("ward_alerts");

        const changeStream = wardAlerts.watch([
            {
                $match: {
                    operationType: "insert",
                    "fullDocument.severity": "critical"
                }
            }
        ]);

        console.log("Watching for critical ward alerts...");

        changeStream.on("change", (change) => {
            const alert = change.fullDocument;

            console.log("\nCRITICAL WARD ALERT!");

            console.log("Ward:", alert.ward);

            console.log("Time:", alert.alert_time);
        });

        changeStream.on("error", (error) => {
            console.error("Change Stream Error:", error);
        });

    } catch (error) {
        console.error("Error:", error);
    }
}

watchWardAlerts();
