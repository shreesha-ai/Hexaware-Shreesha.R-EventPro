
// DAY-6 - SET-2 - TASK-5
// Insurance Policy MongoDB Reports

// 1. CLAIMS PER STATUS

printjson(
    db.claims_notes.aggregate([
        {
            $group: {
                _id: "$claim_status",
                total_claims: { $sum: 1 },
                total_claim_amount: { $sum: "$claim_amount" }
            }
        },
        {
            $sort: { _id: 1 }
        }
    ]).toArray()
);


// 2. AVERAGE SETTLEMENT TIME IN DAYS

printjson(
    db.claims_notes.aggregate([
        {
            $match: {
                settlement_date: { $ne: null }
            }
        },
        {
            $project: {
                settlement_days: {
                    $dateDiff: {
                        startDate: "$claim_date",
                        endDate: "$settlement_date",
                        unit: "day"
                    }
                }
            }
        },
        {
            $group: {
                _id: null,
                average_settlement_days: {
                    $avg: "$settlement_days"
                }
            }
        },
        {
            $project: {
                _id: 0,
                average_settlement_days: {
                    $round: ["$average_settlement_days", 2]
                }
            }
        }
    ]).toArray()
);


// 3. TOP 3 DAMAGE CATEGORIES

printjson(
    db.claims_notes.aggregate([
        {
            $group: {
                _id: "$damage_category",
                total_claims: { $sum: 1 },
                total_claim_amount: { $sum: "$claim_amount" }
            }
        },
        {
            $sort: { total_claims: -1, _id: 1 }
        },
        {
            $limit: 3
        }
    ]).toArray()
);
