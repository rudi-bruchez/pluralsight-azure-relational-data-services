-- Destructive: deliberately damages only the dedicated recovery lab.
SET XACT_ABORT ON;
IF DB_NAME() <> N'LuminaQuantRecoveryLab'
    THROW 50001, 'Use only the dedicated LuminaQuantRecoveryLab database.', 1;
IF NOT EXISTS (SELECT 1 FROM dbo.TradeBooking WHERE BookingId = 100001)
    THROW 50002, 'Insert and record the committed marker first.', 1;
UPDATE dbo.TradeBooking SET Status = 'CANCELLED';
SELECT SYSUTCDATETIME() AS IncidentDeclaredUtc, COUNT(*) AS CancelledBookings
FROM dbo.TradeBooking WHERE Status = 'CANCELLED';
