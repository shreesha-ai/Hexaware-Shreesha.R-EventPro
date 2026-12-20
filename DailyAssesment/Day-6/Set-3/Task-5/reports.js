
// DAY-6 - SET-3 - TASK-5
// Telecom Usage and Billing Reports

// 1. HOURLY USAGE

printjson(
    db.usage_events.aggregate([
        {
            $group: {
                _id: {
                    $dateTrunc: {
                        date: "$event_time",
                        unit: "hour"
                    }
                },
                total_data_used_mb: {
                    $sum: "$data_used_mb"
                },
                total_events: {
                    $sum: 1
                }
            }
        },
        {
            $sort: { _id: 1 }
        }
    ]).toArray()
);


// 2. AVERAGE SESSION LENGTH

printjson(
    db.usage_events.aggregate([
        {
            $group: {
                _id: null,
                average_session_minutes: {
                    $avg: "$session_duration_minutes"
                }
            }
        },
        {
            $project: {
                _id: 0,
                average_session_minutes: {
                    $round: ["$average_session_minutes", 2]
                }
            }
        }
    ]).toArray()
);


// 3. BUSIEST CELL TOWER

printjson(
    db.usage_events.aggregate([
        {
            $group: {
                _id: "$cell_tower",
                total_events: { $sum: 1 },
                total_data_used_mb: {
                    $sum: "$data_used_mb"
                }
            }
        },
        {
            $sort: {
                total_events: -1,
                _id: 1
            }
        },
        {
            $limit: 1
        }
    ]).toArray()
);
