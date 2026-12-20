use("RetailReturnsDB");

db.returns.deleteMany({});
db.returns_feedback.deleteMany({});
db.customers.deleteMany({});
db.stores.deleteMany({});

db.customers.insertMany([
    { customer_id: 1, customer_name: "Arun", city: "Chennai" },
    { customer_id: 2, customer_name: "Priya", city: "Coimbatore" },
    { customer_id: 3, customer_name: "Kumar", city: "Pollachi" },
    { customer_id: 4, customer_name: "Divya", city: "Chennai" }
]);

db.stores.insertMany([
    { store_id: 1, store_name: "Chennai Central", region: "South" },
    { store_id: 2, store_name: "Coimbatore Mall", region: "South" },
    { store_id: 3, store_name: "Bangalore Central", region: "West" },
    { store_id: 4, store_name: "Mumbai Mall", region: "West" }
]);

db.returns.insertMany([
    { return_id: 1, customer_id: 1, store_id: 1, product_name: "Laptop", refund_amount: 75000 },
    { return_id: 2, customer_id: 2, store_id: 1, product_name: "Mobile", refund_amount: 50000 },
    { return_id: 3, customer_id: 3, store_id: 2, product_name: "Headphones", refund_amount: 10000 },
    { return_id: 4, customer_id: 4, store_id: 2, product_name: "Keyboard", refund_amount: 20000 }
]);

db.returns_feedback.insertMany([
    { feedback_id: 1, return_id: 1, rating: 5, comments: "Quick refund" },
    { feedback_id: 2, return_id: 2, rating: 3, comments: "Refund was delayed" },
    { feedback_id: 3, return_id: 3, rating: 4, comments: "Good service" },
    { feedback_id: 4, return_id: 4, rating: 2, comments: "Poor experience" }
]);

// Pipeline 1: Returns with Customer Feedback

db.returns.aggregate([
    {
        $lookup: {
            from: "returns_feedback",
            localField: "return_id",
            foreignField: "return_id",
            as: "feedback"
        }
    }
]);

// Pipeline 2: Customers with Returns and Feedback

db.customers.aggregate([
    {
        $lookup: {
            from: "returns",
            let: { cid: "$customer_id" },
            pipeline: [
                {
                    $match: {
                        $expr: { $eq: ["$customer_id", "$$cid"] }
                    }
                },
                {
                    $lookup: {
                        from: "returns_feedback",
                        localField: "return_id",
                        foreignField: "return_id",
                        as: "feedback"
                    }
                }
            ],
            as: "customer_returns"
        }
    }
]);

// Pipeline 3: Store-wise Refunds with Feedback

db.stores.aggregate([
    {
        $lookup: {
            from: "returns",
            localField: "store_id",
            foreignField: "store_id",
            as: "store_returns"
        }
    },
    {
        $unwind: "$store_returns"
    },
    {
        $lookup: {
            from: "returns_feedback",
            localField: "store_returns.return_id",
            foreignField: "return_id",
            as: "feedback"
        }
    },
    {
        $group: {
            _id: "$store_id",
            store_name: { $first: "$store_name" },
            total_refund: { $sum: "$store_returns.refund_amount" },
            total_feedback: { $sum: { $size: "$feedback" } }
        }
    }
]);