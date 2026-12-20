
use("BankLoanDB");

db.customers.deleteMany({});
db.loans.deleteMany({});
db.repayments.deleteMany({});

db.customers.insertMany([
    { customer_id: 1, customer_name: "Arun", city: "Chennai" },
    { customer_id: 2, customer_name: "Priya", city: "Coimbatore" },
    { customer_id: 3, customer_name: "Karthik", city: "Madurai" },
    { customer_id: 4, customer_name: "Divya", city: "Salem" },
    { customer_id: 5, customer_name: "Ravi", city: "Chennai" },
    { customer_id: 6, customer_name: "Meena", city: "Pollachi" },
    { customer_id: 7, customer_name: "Vijay", city: "Coimbatore" },
    { customer_id: 8, customer_name: "Anand", city: "Madurai" }
]);

db.loans.insertMany([
    { loan_id: 101, customer_id: 1, branch_id: 1, loan_amount: 500000, loan_date: ISODate("2026-01-10"), loan_status: "Active" },
    { loan_id: 102, customer_id: 2, branch_id: 2, loan_amount: 300000, loan_date: ISODate("2026-02-15"), loan_status: "Active" },
    { loan_id: 103, customer_id: 3, branch_id: 3, loan_amount: 700000, loan_date: ISODate("2026-03-20"), loan_status: "Active" },
    { loan_id: 104, customer_id: 4, branch_id: 1, loan_amount: 250000, loan_date: ISODate("2026-04-05"), loan_status: "Active" },
    { loan_id: 105, customer_id: 5, branch_id: 2, loan_amount: 450000, loan_date: ISODate("2026-05-12"), loan_status: "Active" },
    { loan_id: 106, customer_id: 1, branch_id: 3, loan_amount: 200000, loan_date: ISODate("2026-06-01"), loan_status: "Active" },
    { loan_id: 107, customer_id: 6, branch_id: 4, loan_amount: 600000, loan_date: ISODate("2026-06-15"), loan_status: "Active" },
    { loan_id: 108, customer_id: 7, branch_id: 1, loan_amount: 350000, loan_date: ISODate("2026-07-10"), loan_status: "Active" },
    { loan_id: 109, customer_id: 8, branch_id: 2, loan_amount: 150000, loan_date: ISODate("2026-08-05"), loan_status: "Active" },
    { loan_id: 110, customer_id: 2, branch_id: 3, loan_amount: 400000, loan_date: ISODate("2026-09-01"), loan_status: "Active" }
]);

db.repayments.insertMany([
    { repayment_id: 1, loan_id: 101, repayment_date: ISODate("2026-10-01"), amount: 10000 },
    { repayment_id: 2, loan_id: 101, repayment_date: ISODate("2026-11-01"), amount: 10000 },
    { repayment_id: 3, loan_id: 102, repayment_date: ISODate("2026-11-15"), amount: 8000 },
    { repayment_id: 4, loan_id: 103, repayment_date: ISODate("2026-10-20"), amount: 12000 },
    { repayment_id: 5, loan_id: 104, repayment_date: ISODate("2026-12-01"), amount: 7000 },
    { repayment_id: 6, loan_id: 105, repayment_date: ISODate("2026-09-15"), amount: 9000 },
    { repayment_id: 7, loan_id: 106, repayment_date: ISODate("2026-08-01"), amount: 6000 },
    { repayment_id: 8, loan_id: 107, repayment_date: ISODate("2026-12-10"), amount: 11000 },
    { repayment_id: 9, loan_id: 108, repayment_date: ISODate("2026-10-15"), amount: 7500 },
    { repayment_id: 10, loan_id: 109, repayment_date: ISODate("2026-11-20"), amount: 5000 }
]);

// Query 1: Join Loans with Customer Details

db.loans.aggregate([
    {
        $lookup: {
            from: "customers",
            localField: "customer_id",
            foreignField: "customer_id",
            as: "customer_details"
        }
    },
    {
        $unwind: "$customer_details"
    },
    {
        $project: {
            _id: 0,
            loan_id: 1,
            customer_name: "$customer_details.customer_name",
            loan_amount: 1,
            loan_status: 1
        }
    }
]);

// Query 2: Join Loans with Repayment Details

db.loans.aggregate([
    {
        $lookup: {
            from: "repayments",
            localField: "loan_id",
            foreignField: "loan_id",
            as: "repayment_details"
        }
    },
    {
        $project: {
            _id: 0,
            loan_id: 1,
            loan_amount: 1,
            repayment_details: 1
        }
    }
]);

// Query 3: Join Loans with Customer and Last Repayment

db.loans.aggregate([
    {
        $lookup: {
            from: "customers",
            localField: "customer_id",
            foreignField: "customer_id",
            as: "customer_details"
        }
    },
    {
        $unwind: "$customer_details"
    },
    {
        $lookup: {
            from: "repayments",
            let: { current_loan_id: "$loan_id" },
            pipeline: [
                {
                    $match: {
                        $expr: {
                            $eq: ["$loan_id", "$$current_loan_id"]
                        }
                    }
                },
                {
                    $sort: { repayment_date: -1 }
                },
                {
                    $limit: 1
                }
            ],
            as: "last_repayment"
        }
    },
    {
        $unwind: {
            path: "$last_repayment",
            preserveNullAndEmptyArrays: true
        }
    },
    {
        $project: {
            _id: 0,
            loan_id: 1,
            customer_name: "$customer_details.customer_name",
            loan_amount: 1,
            last_repayment_date: "$last_repayment.repayment_date",
            last_repayment_amount: "$last_repayment.amount"
        }
    }
]);
