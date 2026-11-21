-- Add 99,998 historical bookings after postgres.sql, for 100,000 in total.
INSERT INTO trade_booking
    (booking_id, strategy_code, venue_code, quantity, price, status, booked_at_utc)
SELECT n,
       CASE WHEN n % 2 = 0 THEN 'MEANREV' ELSE 'MOMENTUM' END,
       CASE WHEN n % 2 = 0 THEN 'XETR' ELSE 'XPAR' END,
       1.0000, 50.0000, 'BOOKED',
       timestamp '2026-11-14 10:01:00' + (n - 2) * interval '4 seconds'
FROM generate_series(3, 100000) AS n
ON CONFLICT (booking_id) DO NOTHING;

SELECT COUNT(*) AS booking_count, SUM(quantity * price) AS total_notional
FROM trade_booking WHERE status = 'BOOKED';
