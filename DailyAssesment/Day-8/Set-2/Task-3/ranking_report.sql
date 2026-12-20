USE AirlineBookingDB;

SELECT
    f.flight_id,
    f.flight_name,
    p.passenger_name,
    b.fare,

    RANK() OVER (
        PARTITION BY b.flight_id
        ORDER BY b.fare DESC
    ) AS fare_rank,

    DENSE_RANK() OVER (
        PARTITION BY b.flight_id
        ORDER BY b.fare DESC
    ) AS dense_fare_rank

FROM bookings b
JOIN flights f
    ON b.flight_id = f.flight_id
JOIN passengers p
    ON b.passenger_id = p.passenger_id

ORDER BY b.flight_id, b.fare DESC;