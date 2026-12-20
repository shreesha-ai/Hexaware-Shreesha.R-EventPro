USE AirlineBookingDB;

START TRANSACTION;

SELECT seat_id, flight_id, seat_number, seat_status
FROM seats
WHERE seat_id = 7
FOR UPDATE;

UPDATE seats
SET seat_status = 'Booked'
WHERE seat_id = 7
AND seat_status = 'Available';

INSERT INTO bookings
(flight_id, passenger_id, seat_id, fare, booking_date)
SELECT
    flight_id,
    101,
    seat_id,
    5500.00,
    NOW()
FROM seats
WHERE seat_id = 7
AND seat_status = 'Booked'
AND NOT EXISTS (
    SELECT 1
    FROM bookings
    WHERE seat_id = 7
);

COMMIT;

SELECT * FROM seats WHERE seat_id = 7;

SELECT * FROM bookings WHERE seat_id = 7;