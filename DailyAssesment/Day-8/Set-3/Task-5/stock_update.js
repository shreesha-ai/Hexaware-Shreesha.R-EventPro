
const { MongoClient } = require("mongodb");

const uri = "mongodb://127.0.0.1:27017";

async function updateStock() {
    const client = new MongoClient(uri);

    try {
        await client.connect();

        const db = client.db("RetailInventoryDB");
        const products = db.collection("products");

        const result = await products.updateOne(
            {
                product_id: 1,
                stock: { $gte: 2 }
            },
            {
                $inc: { stock: -2 }
            }
        );

        if (result.modifiedCount === 1) {
            console.log("Stock updated successfully.");
        } else {
            console.log("Product not found or insufficient stock.");
        }

        console.log(
            await products.findOne({ product_id: 1 })
        );

    } catch (error) {
        console.error(error);
    } finally {
        await client.close();
    }
}

updateStock();
