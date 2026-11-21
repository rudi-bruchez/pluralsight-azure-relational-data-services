# LuminaQuant trade-booking workload

The requirement sheet for the running example of the course. The numbers are **scenario requirements** for a fictional application, not measurements of Azure.

| Requirement | Value for the exercise | How the course checks it |
| --- | --- | --- |
| Data | One trade-booking database, 100,000 historical bookings, plus strategies and venues | Load the same logical dataset into Azure SQL Database and PostgreSQL flexible server; compare row counts and totals |
| Write load | Up to 20 new bookings per second | Not load-tested in the course; it needs an application workload test |
| Recovery marker | Booking IDs 1–100,001 are inserted in order in this exercise; the maximum committed ID marks the last booking | Compare the maximum ID before the incident with the restored database; this is an exercise-specific marker, not an application audit system |
| Engine constraints | The application can use T-SQL or PostgreSQL; it needs neither SQL Server Agent nor native cross-database queries | Compare Azure SQL Database with Managed Instance and PostgreSQL flexible server |
| Availability | Survive a single availability-zone failure in the production design | Compare zone-redundant options; verify the configuration in Azure. No outage is induced in the course |
| Accidental-change RPO | No more than 15 minutes of committed bookings lost | Choose a restore point before the incident and compare the last committed marker in the source and the restored database |
| Accidental-change RTO | Application queries resume within 90 minutes | Time from incident declaration to a successful query against the recovered endpoint, including reconnection |
| PITR window | Seven days | Check the effective retention in Azure; longer retention is a separate choice |
| Regional outage | Comparison only | Geo-restore and replication options are explained; no regional failure or geo-restore is run |
