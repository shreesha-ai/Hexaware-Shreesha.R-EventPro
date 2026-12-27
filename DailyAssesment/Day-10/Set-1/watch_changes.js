
const { MongoClient } = require("mongodb");

const uri = "mongodb://localhost:27017";

async function watchPriceChanges() {
    const client = new MongoClient(uri);

    try {
        await client.connect();

        console.log("Connected to MongoDB");

        const database = client.db("RetailPriceAuditDB");
        const products = database.collection("products");

        const changeStream = products.watch([
            {
                $match: {
                    operationType: "update"
                }
            }
        ]);

        console.log("Watching for product price changes...");

        changeStream.on("change", (change) => {
            const updatedFields =
                change.updateDescription.updatedFields;

            if (updatedFields.selling_price !== undefined) {
                console.log("\nPrice Change Detected");

                console.log("Product ID:", change.documentKey._id);

                console.log(
                    "New Price:",
                    updatedFields.selling_price
                );

                console.log(
                    "Updated Fields:",
                    updatedFields
                );
            }
        });

        changeStream.on("error", (error) => {
            console.error("Change Stream Error:", error);
        });

    } catch (error) {
        console.error("Error:", error);
    }
}

watchPriceChanges();
