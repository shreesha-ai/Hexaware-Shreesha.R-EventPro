
// Select Database
use("RetailOrderDB");

// Insert Sample Orders
db.orders.insertMany([
    {
        orderId: 1001,
        customerName: "Arun",
        status: "Pending"
    },
    {
        orderId: 1002,
        customerName: "Priya",
        status: "Completed"
    },
    {
        orderId: 1003,
        customerName: "Kavin",
        status: "Pending"
    },
    {
        orderId: 1004,
        customerName: "Ravi",
        status: "Shipped"
    },
    {
        orderId: 1005,
        customerName: "Divya",
        status: "Completed"
    }
]);

// Create MongoDB View
db.createView(
    "order_status_counts",
    "orders",
    [
        {
            $group: {
                _id: "$status",
                totalOrders: {
                    $sum: 1
                }
            }
        },
        {
            $project: {
                _id: 0,
                status: "$_id",
                totalOrders: 1
            }
        }
    ]
);

// Display View
db.order_status_counts.find();
