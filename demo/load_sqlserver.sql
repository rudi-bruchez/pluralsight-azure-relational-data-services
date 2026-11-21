-- Add 99,998 historical bookings after sqlserver.sql, for 100,000 in total.
;WITH Numbers AS (
    SELECT TOP (99998)
        CAST(ROW_NUMBER() OVER (ORDER BY a.object_id, b.object_id) + 2 AS int) AS BookingId
    FROM sys.all_objects AS a CROSS JOIN sys.all_objects AS b
)
INSERT INTO dbo.TradeBooking
    (BookingId, StrategyCode, VenueCode, Quantity, Price, Status, BookedAtUtc)
SELECT n.BookingId,
       CASE WHEN n.BookingId % 2 = 0 THEN 'MEANREV' ELSE 'MOMENTUM' END,
       CASE WHEN n.BookingId % 2 = 0 THEN 'XETR' ELSE 'XPAR' END,
       1.0000, 50.0000, 'BOOKED',
       DATEADD(second, (n.BookingId - 2) * 4, CONVERT(datetime2(0), '2026-11-14T10:01:00'))
FROM Numbers AS n
WHERE NOT EXISTS (SELECT 1 FROM dbo.TradeBooking AS b WHERE b.BookingId = n.BookingId);
GO

SELECT COUNT(*) AS BookingCount, SUM(Quantity * Price) AS TotalNotional
FROM dbo.TradeBooking WHERE Status = 'BOOKED';
GO
