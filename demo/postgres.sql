-- LuminaQuant trade-booking fixture. Run in the dedicated course database.
CREATE TABLE IF NOT EXISTS trade_booking (
    booking_id integer PRIMARY KEY,
    strategy_code varchar(20) NOT NULL,
    venue_code varchar(20) NOT NULL,
    quantity numeric(18,4) NOT NULL,
    price numeric(18,4) NOT NULL,
    status varchar(12) NOT NULL,
    booked_at_utc timestamp(0) NOT NULL
);

INSERT INTO trade_booking (booking_id, strategy_code, venue_code, quantity, price, status, booked_at_utc)
VALUES
    (1, 'MOMENTUM', 'XPAR', 10.0000, 52.3000, 'BOOKED', '2026-11-14 10:00:00'),
    (2, 'MEANREV', 'XETR', 8.0000, 91.7500, 'BOOKED', '2026-11-14 10:01:00')
ON CONFLICT (booking_id) DO NOTHING;

SELECT booking_id, strategy_code, venue_code, quantity, price, status, booked_at_utc
FROM trade_booking ORDER BY booking_id;
SELECT COUNT(*) AS booking_count, SUM(quantity * price) AS total_notional
FROM trade_booking WHERE status = 'BOOKED';
