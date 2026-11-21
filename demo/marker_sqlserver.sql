SET XACT_ABORT ON;
IF DB_NAME() <> N'LuminaQuantRecoveryLab'
    THROW 50001, 'Use only the dedicated LuminaQuantRecoveryLab database.', 1;
INSERT INTO dbo.TradeBooking
    (BookingId, StrategyCode, VenueCode, Quantity, Price, Status, BookedAtUtc)
VALUES (100001, 'MOMENTUM', 'XPAR', 1, 50, 'BOOKED', SYSUTCDATETIME());
SELECT BookingId, BookedAtUtc FROM dbo.TradeBooking WHERE BookingId = 100001;
