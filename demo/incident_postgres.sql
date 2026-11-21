-- Destructive: run only on the disposable course server, database luminaquant.
\set ON_ERROR_STOP on
DO $$ BEGIN
    IF current_database() <> 'luminaquant' THEN
        RAISE EXCEPTION 'Use only the dedicated luminaquant database';
    END IF;
    IF NOT EXISTS (SELECT 1 FROM public.trade_booking WHERE booking_id = 100001) THEN
        RAISE EXCEPTION 'Insert and record the committed marker first';
    END IF;
END $$;
DROP TABLE public.trade_booking;
SELECT timezone('UTC', clock_timestamp()) AS incident_declared_utc;
