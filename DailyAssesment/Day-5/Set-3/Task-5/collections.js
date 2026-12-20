
const { MongoClient } = require("mongodb");

const uri = "mongodb://127.0.0.1:27017";

async function run() {
    const client = new MongoClient(uri);

    try {
        await client.connect();

        const db = client.db("HospitalRecordsDB");

        await db.collection("clinical_notes").drop().catch(() => {});

        await db.createCollection("clinical_notes", {
            validator: {
                $jsonSchema: {
                    bsonType: "object",
                    required: [
                        "patient_id",
                        "diagnosis",
                        "doctor_name"
                    ],
                    properties: {
                        patient_id: {
                            bsonType: "int"
                        },
                        diagnosis: {
                            bsonType: "string"
                        },
                        doctor_name: {
                            bsonType: "string"
                        },
                        prescription: {
                            bsonType: "string"
                        },
                        symptoms: {
                            bsonType: "array",
                            items: {
                                bsonType: "string"
                            }
                        },
                        test_results: {
                            bsonType: "object"
                        },
                        follow_up_date: {
                            bsonType: "date"
                        }
                    }
                }
            }
        });

        const notes = db.collection("clinical_notes");

        // Insert two documents with different structures
        await notes.insertMany([
            {
                patient_id: 1,
                diagnosis: "Heart Pain",
                doctor_name: "Dr. Kumar",
                prescription: "Medicine A",
                symptoms: ["Chest pain", "Fatigue"],
                test_results: {
                    blood_pressure: "120/80",
                    ecg: "Normal"
                },
                follow_up_date: new Date("2027-01-10")
            },
            {
                patient_id: 2,
                diagnosis: "Headache",
                doctor_name: "Dr. Priya",
                symptoms: ["Headache", "Dizziness"],
                test_results: {
                    temperature: "Normal",
                    scan: "Not required"
                }
            }
        ]);

        console.log("Clinical notes inserted.");

        // Display all clinical notes
        console.log("All clinical notes:");
        console.log(await notes.find().toArray());

        // Query documents by diagnosis
        console.log("Clinical notes for Heart Pain:");
        console.log(
            await notes.find({
                diagnosis: "Heart Pain"
            }).toArray()
        );

    } catch (error) {
        console.error(error);
    } finally {
        await client.close();
    }
}

run();
