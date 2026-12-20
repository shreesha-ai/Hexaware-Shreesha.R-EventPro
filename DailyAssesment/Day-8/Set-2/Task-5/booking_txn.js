
const { MongoClient } = require("mongodb");

const uri = "mongodb://127.0.0.1:27017/?replicaSet=rs0";

async function bookSeat() {
    const client = new MongoClient(uri);

    try {
        await client.connect();

        const db = client.db("AirlineBookingDB");
        const seats = db.collection("seats");
        const bookings = db.collection("bookings");

        const session = client.startSession();

        try {
            await session.withTransaction(async () => {
                const result = await seats.updateOne(
                    {
                        seat_id: 9,
                        seat_status: "Available"
                    },
                    {
                        $set: { seat_status: "Booked" }
                    },
                    { session }
                );

                if (result.modifiedCount !== 1) {
                    throw new Error("Seat is already booked or unavailable");
                }

                await bookings.insertOne(
                    {
                        flight_id: 3,
                        passenger_id: 103,
                        seat_id: 9,
                        fare: 7000,
                        booking_date: new Date()
                    },
                    { session }
                );
            });

            console.log("Booking successful!");
        } finally {
            await session.endSession();
        }

        console.log("Seat:");
        console.log(await seats.findOne({ seat_id: 9 }));

        console.log("Booking:");
        console.log(await bookings.findOne({ seat_id: 9 }));

    } catch (error) {
        console.error("Booking failed:", error.message);
    } finally {
        await client.close();
    }
}

bookSeat();
