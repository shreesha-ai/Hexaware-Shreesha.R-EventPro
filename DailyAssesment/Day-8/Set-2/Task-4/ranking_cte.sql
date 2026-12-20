USE AirlineBookingDB;

WITH ranked_bookings AS (
    SELECT
        b.booking_id,
        b.flight_id,
        b.passenger_id,
        b.fare,
        b.booking_date,

        RANK() OVER (
            PARTITION BY b.flight_id
            ORDER BY b.fare DESC
        ) AS fare_rank,

        DENSE_RANK() OVER (
            PARTITION BY b.flight_id
            ORDER BY b.fare DESC
        ) AS dense_fare_rank

    FROM bookings b
)

SELECT
    f.flight_name,
    p.passenger_name,
    rb.fare,
    rb.fare_rank,
    rb.dense_fare_rank,

    SUM(rb.fare) OVER (
        PARTITION BY rb.flight_id
        ORDER BY rb.booking_date, rb.booking_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total_revenue

FROM ranked_bookings rb
JOIN flights f
    ON rb.flight_id = f.flight_id
JOIN passengers p
    ON rb.passenger_id = p.passenger_id

ORDER BY rb.flight_id, rb.booking_date, rb.booking_id;