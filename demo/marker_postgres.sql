\set ON_ERROR_STOP on
DO $$ BEGIN
    IF current_database() <> 'luminaquant' THEN
        RAISE EXCEPTION 'Use only the dedicated luminaquant database';
    END IF;
END $$;
INSERT INTO public.trade_booking
    (booking_id, strategy_code, venue_code, quantity, price, status, booked_at_utc)
VALUES (100001, 'MOMENTUM', 'XPAR', 1, 50, 'BOOKED', timezone('UTC', clock_timestamp()));
SELECT booking_id, booked_at_utc FROM public.trade_booking WHERE booking_id = 100001;
