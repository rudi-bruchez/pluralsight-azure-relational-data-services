-- LuminaQuant trade-booking fixture. Run in the dedicated course database.
IF OBJECT_ID(N'dbo.TradeBooking', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.TradeBooking (
        BookingId int NOT NULL PRIMARY KEY,
        StrategyCode varchar(20) NOT NULL,
        VenueCode varchar(20) NOT NULL,
        Quantity decimal(18,4) NOT NULL,
        Price decimal(18,4) NOT NULL,
        Status varchar(12) NOT NULL,
        BookedAtUtc datetime2(0) NOT NULL
    );
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.TradeBooking WHERE BookingId = 1)
    INSERT INTO dbo.TradeBooking VALUES (1, 'MOMENTUM', 'XPAR', 10.0000, 52.3000, 'BOOKED', '2026-11-14T10:00:00');
IF NOT EXISTS (SELECT 1 FROM dbo.TradeBooking WHERE BookingId = 2)
    INSERT INTO dbo.TradeBooking VALUES (2, 'MEANREV', 'XETR', 8.0000, 91.7500, 'BOOKED', '2026-11-14T10:01:00');
GO

SELECT BookingId, StrategyCode, VenueCode, Quantity, Price, Status, BookedAtUtc
FROM dbo.TradeBooking ORDER BY BookingId;
SELECT COUNT(*) AS BookingCount, SUM(Quantity * Price) AS TotalNotional
FROM dbo.TradeBooking WHERE Status = 'BOOKED';
GO
