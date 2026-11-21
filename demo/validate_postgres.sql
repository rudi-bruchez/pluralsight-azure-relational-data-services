\set ON_ERROR_STOP on
SELECT current_database(), version();
SELECT COUNT(*) AS booking_count, MAX(booking_id) AS last_booking_id,
       SUM(quantity * price) AS total_notional FROM public.trade_booking;
SELECT status, COUNT(*) AS booking_count FROM public.trade_booking GROUP BY status;
SELECT booking_id, booked_at_utc FROM public.trade_booking ORDER BY booking_id DESC LIMIT 1;
