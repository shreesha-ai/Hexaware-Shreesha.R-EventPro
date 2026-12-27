
// Select Database
use("TelecomDB");

// Insert Sample Notification Logs
db.notification_log.insertMany([
    {
        notificationId: 1,
        subscriberId: 101,
        message: "Low balance alert",
        isRead: false
    },
    {
        notificationId: 2,
        subscriberId: 101,
        message: "Recharge reminder",
        isRead: false
    },
    {
        notificationId: 3,
        subscriberId: 102,
        message: "Recharge successful",
        isRead: true
    },
    {
        notificationId: 4,
        subscriberId: 103,
        message: "Low balance alert",
        isRead: false
    },
    {
        notificationId: 5,
        subscriberId: 103,
        message: "Recharge reminder",
        isRead: false
    },
    {
        notificationId: 6,
        subscriberId: 104,
        message: "Recharge successful",
        isRead: true
    }
]);

// Create MongoDB View
db.createView(
    "unread_notification_counts",
    "notification_log",
    [
        {
            $match: {
                isRead: false
            }
        },
        {
            $group: {
                _id: "$subscriberId",
                unreadCount: {
                    $sum: 1
                }
            }
        },
        {
            $project: {
                _id: 0,
                subscriberId: "$_id",
                unreadCount: 1
            }
        }
    ]
);

// Display Unread Notification Counts
db.unread_notification_counts.find();
