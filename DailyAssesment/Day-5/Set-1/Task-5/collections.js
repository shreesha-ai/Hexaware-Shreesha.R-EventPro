
const { MongoClient } = require("mongodb");

const uri = "mongodb://127.0.0.1:27017";

async function run() {
    const client = new MongoClient(uri);

    try {
        await client.connect();

        const db = client.db("RetailInventory3NFDB");

        // Create reviews collection with JSON Schema validation
        try {
            await db.createCollection("reviews", {
                validator: {
                    $jsonSchema: {
                        bsonType: "object",
                        required: [
                            "review_id",
                            "sku",
                            "customer_name",
                            "rating",
                            "review_text"
                        ],
                        properties: {
                            review_id: {
                                bsonType: "int"
                            },
                            sku: {
                                bsonType: "string"
                            },
                            customer_name: {
                                bsonType: "string"
                            },
                            rating: {
                                bsonType: "int",
                                minimum: 1,
                                maximum: 5
                            },
                            review_text: {
                                bsonType: "string"
                            }
                        }
                    }
                }
            });

            console.log("Reviews collection created.");
        } catch (error) {
            if (error.code === 48) {
                console.log("Reviews collection already exists.");
            } else {
                throw error;
            }
        }

        const reviews = db.collection("reviews");

        // Insert reviews
        await reviews.insertMany([
            {
                review_id: 1,
                sku: "SKU001",
                customer_name: "Arun",
                rating: 5,
                review_text: "Excellent laptop. Good performance."
            },
            {
                review_id: 2,
                sku: "SKU002",
                customer_name: "Priya",
                rating: 4,
                review_text: "Comfortable office chair."
            },
            {
                review_id: 3,
                sku: "SKU003",
                customer_name: "Kumar",
                rating: 3,
                review_text: "Average quality."
            }
        ]);

        console.log("Reviews inserted.");

        // Find all reviews
        console.log("All reviews:");
        console.log(await reviews.find().toArray());

        // Update one review
        await reviews.updateOne(
            { review_id: 3 },
            { $set: { rating: 4, review_text: "Good quality." } }
        );

        console.log("Review updated.");

        // Delete one review
        await reviews.deleteOne({ review_id: 2 });

        console.log("Review deleted.");

        // Display remaining reviews
        console.log("Remaining reviews:");
        console.log(await reviews.find().toArray());

    } catch (error) {
        console.error(error);
    } finally {
        await client.close();
    }
}

run();
