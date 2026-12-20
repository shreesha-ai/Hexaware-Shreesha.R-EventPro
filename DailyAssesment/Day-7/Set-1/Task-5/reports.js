
// MongoDB $lookup Aggregation Reports

// Select database: LogisticsDB
// Run using: mongosh LogisticsDB reports.js

// Clear old collections to avoid duplicate records when rerunning
db.shipments.drop();
db.delivery_events.drop();
db.customers.drop();
db.carriers.drop();

// --------------------------------------
// 1. INSERT CUSTOMERS
// --------------------------------------

db.customers.insertMany([
    { customer_id: 1, customer_name: "Arun", city: "Chennai" },
    { customer_id: 2, customer_name: "Priya", city: "Coimbatore" },
    { customer_id: 3, customer_name: "Karthik", city: "Madurai" },
    { customer_id: 4, customer_name: "Divya", city: "Salem" },
    { customer_id: 5, customer_name: "Ravi", city: "Chennai" },
    { customer_id: 6, customer_name: "Meena", city: "Trichy" }
]);

// --------------------------------------
// 2. INSERT CARRIERS
// --------------------------------------

db.carriers.insertMany([
    { carrier_id: 1, carrier_name: "BlueDart" },
    { carrier_id: 2, carrier_name: "Delhivery" },
    { carrier_id: 3, carrier_name: "DTDC" },
    { carrier_id: 4, carrier_name: "Professional Couriers" }
]);

// --------------------------------------
// 3. INSERT SHIPMENTS
// --------------------------------------

db.shipments.insertMany([
    { shipment_id: 1001, customer_id: 1, carrier_id: 1, hub_id: 1, destination_hub_id: 2, shipment_date: ISODate("2026-11-01"), delivery_date: ISODate("2026-11-03"), shipping_cost: 500, status: "Delivered" },
    { shipment_id: 1002, customer_id: 2, carrier_id: 2, hub_id: 2, destination_hub_id: 3, shipment_date: ISODate("2026-11-02"), delivery_date: ISODate("2026-11-07"), shipping_cost: 700, status: "Delayed" },
    { shipment_id: 1003, customer_id: 3, carrier_id: 1, hub_id: 3, destination_hub_id: 1, shipment_date: ISODate("2026-11-05"), delivery_date: ISODate("2026-11-06"), shipping_cost: 300, status: "Delivered" },
    { shipment_id: 1004, customer_id: 4, carrier_id: 3, hub_id: 1, destination_hub_id: 4, shipment_date: ISODate("2026-11-08"), delivery_date: ISODate("2026-11-12"), shipping_cost: 900, status: "Delayed" },
    { shipment_id: 1005, customer_id: 5, carrier_id: 2, hub_id: 2, destination_hub_id: 1, shipment_date: ISODate("2026-11-10"), delivery_date: ISODate("2026-11-11"), shipping_cost: 400, status: "Delivered" },
    { shipment_id: 1006, customer_id: 1, carrier_id: 3, hub_id: 3, destination_hub_id: 2, shipment_date: ISODate("2026-11-12"), delivery_date: ISODate("2026-11-16"), shipping_cost: 600, status: "Delayed" },
    { shipment_id: 1007, customer_id: 6, carrier_id: 1, hub_id: 1, destination_hub_id: 3, shipment_date: ISODate("2026-11-15"), delivery_date: ISODate("2026-11-16"), shipping_cost: 350, status: "Delivered" },
    { shipment_id: 1008, customer_id: 2, carrier_id: 2, hub_id: 4, destination_hub_id: 1, shipment_date: ISODate("2026-11-18"), delivery_date: ISODate("2026-11-22"), shipping_cost: 800, status: "Delayed" },
    { shipment_id: 1009, customer_id: 3, carrier_id: 3, hub_id: 2, destination_hub_id: 4, shipment_date: ISODate("2026-11-20"), delivery_date: ISODate("2026-11-21"), shipping_cost: 450, status: "Delivered" },
    { shipment_id: 1010, customer_id: 4, carrier_id: 1, hub_id: 3, destination_hub_id: 1, shipment_date: ISODate("2026-11-22"), delivery_date: ISODate("2026-11-25"), shipping_cost: 750, status: "Delayed" },
    { shipment_id: 1011, customer_id: 1, carrier_id: 1, hub_id: 1, destination_hub_id: 1, shipment_date: ISODate("2026-11-26"), delivery_date: ISODate("2026-11-27"), shipping_cost: 250, status: "Delivered" },
    { shipment_id: 1012, customer_id: 1, carrier_id: 1, hub_id: 1, destination_hub_id: 3, shipment_date: ISODate("2026-11-27"), delivery_date: ISODate("2026-11-28"), shipping_cost: 300, status: "Delivered" },
    { shipment_id: 1013, customer_id: 1, carrier_id: 1, hub_id: 1, destination_hub_id: 4, shipment_date: ISODate("2026-11-28"), delivery_date: ISODate("2026-11-29"), shipping_cost: 350, status: "Delivered" },
    { shipment_id: 1014, customer_id: 1, carrier_id: 1, hub_id: 1, destination_hub_id: 5, shipment_date: ISODate("2026-11-29"), delivery_date: ISODate("2026-11-30"), shipping_cost: 400, status: "Delivered" }
]);

// --------------------------------------
// 4. INSERT DELIVERY EVENTS
// --------------------------------------

db.delivery_events.insertMany([
    { event_id: 1, shipment_id: 1001, event_date: ISODate("2026-11-01T09:00:00Z"), event_status: "Picked Up", location: "Chennai" },
    { event_id: 2, shipment_id: 1001, event_date: ISODate("2026-11-02T10:00:00Z"), event_status: "In Transit", location: "Coimbatore" },
    { event_id: 3, shipment_id: 1001, event_date: ISODate("2026-11-03T11:00:00Z"), event_status: "Delivered", location: "Coimbatore" },
    { event_id: 4, shipment_id: 1002, event_date: ISODate("2026-11-02T08:00:00Z"), event_status: "Picked Up", location: "Coimbatore" },
    { event_id: 5, shipment_id: 1002, event_date: ISODate("2026-11-05T12:00:00Z"), event_status: "Delayed", location: "Madurai" },
    { event_id: 6, shipment_id: 1003, event_date: ISODate("2026-11-05T09:00:00Z"), event_status: "Picked Up", location: "Madurai" },
    { event_id: 7, shipment_id: 1003, event_date: ISODate("2026-11-06T15:00:00Z"), event_status: "Delivered", location: "Chennai" },
    { event_id: 8, shipment_id: 1004, event_date: ISODate("2026-11-08T10:00:00Z"), event_status: "Picked Up", location: "Chennai" },
    { event_id: 9, shipment_id: 1004, event_date: ISODate("2026-11-12T16:00:00Z"), event_status: "Delivered", location: "Salem" },
    { event_id: 10, shipment_id: 1005, event_date: ISODate("2026-11-10T11:00:00Z"), event_status: "Delivered", location: "Chennai" },
    { event_id: 11, shipment_id: 1006, event_date: ISODate("2026-11-12T09:00:00Z"), event_status: "Delayed", location: "Madurai" },
    { event_id: 12, shipment_id: 1007, event_date: ISODate("2026-11-16T14:00:00Z"), event_status: "Delivered", location: "Madurai" },
    { event_id: 13, shipment_id: 1008, event_date: ISODate("2026-11-22T17:00:00Z"), event_status: "Delayed", location: "Chennai" }
]);

// ======================================
// REPORT 1: SHIPMENTS WITH DELIVERY EVENTS
// ======================================

print("\nREPORT 1: SHIPMENTS WITH DELIVERY EVENTS");

db.shipments.aggregate([
    {
        $lookup: {
            from: "delivery_events",
            localField: "shipment_id",
            foreignField: "shipment_id",
            as: "delivery_events"
        }
    },
    {
        $match: {
            "delivery_events.0": { $exists: true }
        }
    },
    {
        $project: {
            _id: 0,
            shipment_id: 1,
            customer_id: 1,
            status: 1,
            delivery_events: 1
        }
    }
]).forEach(printjson);

// ======================================
// REPORT 2: CUSTOMERS WITH THEIR SHIPMENTS
// ======================================

print("\nREPORT 2: CUSTOMERS WITH SHIPMENTS");

db.customers.aggregate([
    {
        $lookup: {
            from: "shipments",
            localField: "customer_id",
            foreignField: "customer_id",
            as: "shipments"
        }
    },
    {
        $project: {
            _id: 0,
            customer_id: 1,
            customer_name: 1,
            city: 1,
            shipment_count: { $size: "$shipments" },
            shipments: 1
        }
    }
]).forEach(printjson);

// ======================================
// REPORT 3: CARRIERS WITH DELAY STATISTICS
// ======================================

print("\nREPORT 3: CARRIER DELAY STATISTICS");

db.carriers.aggregate([
    {
        $lookup: {
            from: "shipments",
            let: { carrierId: "$carrier_id" },
            pipeline: [
                {
                    $match: {
                        $expr: {
                            $eq: ["$carrier_id", "$$carrierId"]
                        }
                    }
                },
                {
                    $addFields: {
                        transit_days: {
                            $dateDiff: {
                                startDate: "$shipment_date",
                                endDate: "$delivery_date",
                                unit: "day"
                            }
                        }
                    }
                },
                {
                    $group: {
                        _id: null,
                        total_shipments: { $sum: 1 },
                        average_transit_days: { $avg: "$transit_days" },
                        delayed_shipments: {
                            $sum: {
                                $cond: [
                                    { $eq: ["$status", "Delayed"] },
                                    1,
                                    0
                                ]
                            }
                        }
                    }
                }
            ],
            as: "delay_statistics"
        }
    },
    {
        $project: {
            _id: 0,
            carrier_id: 1,
            carrier_name: 1,
            delay_statistics: 1
        }
    }
]).forEach(printjson);

// ======================================
// EMBEDDING VS $lookup
// ======================================

// Embedding is useful when related data is small,
// frequently accessed together, and does not change independently.
//
// $lookup is useful when data is stored in separate collections,
// shared by multiple documents, or updated independently.
//
// Example: Delivery events can be embedded in a shipment document
// if they are always accessed together with that shipment.