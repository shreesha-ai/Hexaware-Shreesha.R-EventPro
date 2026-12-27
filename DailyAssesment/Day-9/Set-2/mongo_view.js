
// Select Database
use("InsuranceDB");

// Insert Sample Customer Communications
db.customer_communications.insertMany([
    {
        communicationId: 1,
        customerName: "Arun",
        message: "Policy renewal issue",
        type: "Complaint",
        status: "Unresolved"
    },
    {
        communicationId: 2,
        customerName: "Priya",
        message: "Premium payment confirmation",
        type: "Enquiry",
        status: "Resolved"
    },
    {
        communicationId: 3,
        customerName: "Kavin",
        message: "Claim processing delay",
        type: "Complaint",
        status: "Unresolved"
    },
    {
        communicationId: 4,
        customerName: "Divya",
        message: "Policy information request",
        type: "Enquiry",
        status: "Resolved"
    },
    {
        communicationId: 5,
        customerName: "Ravi",
        message: "Incorrect premium amount",
        type: "Complaint",
        status: "Unresolved"
    }
]);

// Create MongoDB View
db.createView(
    "unresolved_complaints",
    "customer_communications",
    [
        {
            $match: {
                type: "Complaint",
                status: "Unresolved"
            }
        }
    ]
);

// Display Unresolved Complaints
db.unresolved_complaints.find();
