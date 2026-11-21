# LuminaQuant local database fixture

The two files create the same two bookings in a dedicated test database, then return the rows and their total notional. Replaying either file must leave two rows and a total of `1257.00000000`. These are fixture values, not an Azure performance measurement.

Run `load_sqlserver.sql` or `load_postgres.sql` after the corresponding two-row fixture to reach the scenario's 100,000 historical bookings. Replaying a load file must leave the count and total unchanged. The extra rows use a fixed quantity and price so that both engines can be checked against the same exact total.

The checked full-dataset result is 100,000 bookings and `5001157.00000000` total notional. A later recovery marker must use ID 100001 or higher, so it cannot be confused with the historical fixture.

Run `sqlserver.sql` with `sqlcmd -i` in an empty SQL Server database and `postgres.sql` with `psql -v ON_ERROR_STOP=1 -f` in an empty PostgreSQL database. The SQL Server file uses `GO` batch separators; the PostgreSQL file does not. Both are idempotent for the seeded bookings.

This fixture is for schema and query development. Azure service tier, networking, backup retention, zone redundancy, point-in-time restore and RTO are verified against actual Azure services in later course exercises.
