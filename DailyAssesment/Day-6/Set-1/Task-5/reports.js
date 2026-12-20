
// DAY-6 - SET-1 - TASK-5
// Retail Sales MongoDB Aggregation Reports

// 1. MONTH-WISE SALES

printjson(
    db.order_items.aggregate([
        {
            $lookup: {
                from: "orders",
                localField: "order_id",
                foreignField: "order_id",
                as: "order"
            }
        },
        { $unwind: "$order" },
        {
            $group: {
                _id: {
                    $dateToString: {
                        format: "%Y-%m",
                        date: "$order.order_date"
                    }
                },
                monthly_sales: {
                    $sum: {
                        $multiply: ["$quantity", "$unit_price"]
                    }
                }
            }
        },
        { $sort: { _id: 1 } }
    ]).toArray()
);


// 2. TOP 5 PRODUCTS BY REVENUE

printjson(
    db.order_items.aggregate([
        {
            $lookup: {
                from: "products",
                localField: "product_id",
                foreignField: "product_id",
                as: "product"
            }
        },
        { $unwind: "$product" },
        {
            $group: {
                _id: "$product.product_name",
                total_revenue: {
                    $sum: {
                        $multiply: ["$quantity", "$unit_price"]
                    }
                }
            }
        },
        { $sort: { total_revenue: -1 } },
        { $limit: 5 }
    ]).toArray()
);


// 3. AVERAGE BASKET VALUE PER CITY

printjson(
    db.order_items.aggregate([
        {
            $lookup: {
                from: "orders",
                localField: "order_id",
                foreignField: "order_id",
                as: "order"
            }
        },
        { $unwind: "$order" },
        {
            $group: {
                _id: "$order.order_id",
                customer_id: { $first: "$order.customer_id" },
                order_total: {
                    $sum: {
                        $multiply: ["$quantity", "$unit_price"]
                    }
                }
            }
        },
        {
            $lookup: {
                from: "customers",
                localField: "customer_id",
                foreignField: "customer_id",
                as: "customer"
            }
        },
        { $unwind: "$customer" },
        {
            $group: {
                _id: "$customer.city",
                average_basket_value: {
                    $avg: "$order_total"
                }
            }
        },
        { $sort: { _id: 1 } }
    ]).toArray()
);
