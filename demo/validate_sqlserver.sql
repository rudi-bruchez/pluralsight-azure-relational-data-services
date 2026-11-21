SELECT DB_NAME() AS DatabaseName;
SELECT COUNT(*) AS BookingCount, MAX(BookingId) AS LastBookingId,
       SUM(Quantity * Price) AS TotalNotional FROM dbo.TradeBooking;
SELECT Status, COUNT(*) AS BookingCount FROM dbo.TradeBooking GROUP BY Status;
SELECT TOP (1) BookingId, BookedAtUtc FROM dbo.TradeBooking ORDER BY BookingId DESC;
