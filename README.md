# Deploying, Validating, and Protecting Azure Relational Data Services

Course files for the Pluralsight course of the same name, by Rudi Bruchez.

- `WORKLOAD.md`: the LuminaQuant requirement sheet used throughout the course.
- `azure/`: Azure CLI scripts, each in Bash and PowerShell. Run one explicitly chosen operation, not every file in the folder.
- `demo/`: schema, historical load, live marker, deliberately destructive incident, validation queries, and the recovery report template, for SQL Server and PostgreSQL.

## Before you run anything

Install the Azure CLI (the course uses 2.92.0), sign in with `az login`, and check `az account show`. Every script requires `COURSE_SUBSCRIPTION` and passes it explicitly to each Azure command.

| Variable | Purpose |
| --- | --- |
| `COURSE_SUBSCRIPTION` | Azure subscription ID or name |
| `COURSE_GROUP` | Dedicated resource group |
| `COURSE_SQL_SERVER` | Globally unique logical-server name |
| `COURSE_SQL_PASSWORD` | Password for the SQL administrator login, `luminaquantadmin`; never commit it |
| `COURSE_CLIENT_IP` | Current public IPv4 address of your client |
| `COURSE_PG_SERVER` | Available PostgreSQL server name |
| `COURSE_PG_PASSWORD` | Temporary provisioning password; never commit it |
| `COURSE_PG_RECOVERED` | Available name for the restored PostgreSQL server |
| `COURSE_RESTORE_UTC` | Eligible UTC restore point from before the incident, ISO 8601 |

Bash: `export COURSE_GROUP=my-group`. PowerShell: `$env:COURSE_GROUP = 'my-group'`.

## Operations and cost

| Operation | Scripts | Cost |
| --- | --- | --- |
| Free SQL server and database, SQL administrator login, one-IP firewall rule | `deploy-sql-free` | Azure SQL Database free offer, auto-pause at the free limit |
| Separate SQL recovery source | `deploy-sql-recovery` | Billable |
| PostgreSQL 18 with zonal resiliency | `deploy-postgres` | Billable; the resource group must exist |
| Azure SQL point-in-time restore | `restore-sql` | Billable target; the source is `LuminaQuantRecoveryLab` |
| PostgreSQL point-in-time restore | `restore-postgres` | Billable new server |

Review the price of every billable resource in your region before you create it, and delete the resources you created when you are done. No script deletes anything for you.

## Data and recovery exercise

1. Run `demo/sqlserver.sql` or `demo/postgres.sql` in a dedicated database, then the matching `load_*.sql`. Expected baseline: 100,000 `BOOKED` rows, last ID 100000, total 5001157.
2. For the restore exercise, the SQL source must be named `LuminaQuantRecoveryLab`; PostgreSQL uses the database `luminaquant`. Check the server and the database before running an incident file.
3. Run the matching `marker_*.sql` once, record booking 100001 and its UTC time, and wait for a restore point that contains it.
4. Only on the disposable recovery source, run `incident_*.sql` and record the incident declaration time. **These files are destructive**: SQL cancels every booking, PostgreSQL drops the table.
5. Restore to the recorded point with the matching restore script, reconnect to the new resource and run `validate_*.sql`. With the marker recovered: 100,001 rows and a total of 5001207.
6. Fill in `demo/recovery-report.md` with your own timestamps.

For Azure SQL, use `sqlcmd` (Go version) with `-b` and the SQL login `luminaquantadmin`, as in the videos. It reads the password from `SQLCMDPASSWORD`, so the password stays off the command line:

```powershell
$env:SQLCMDPASSWORD = Read-Host 'SQL admin password' -AsSecureString | ConvertFrom-SecureString -AsPlainText
sqlcmd -S "$env:COURSE_SQL_SERVER.database.windows.net" -d LuminaQuantFree -U luminaquantadmin -b -i demo/sqlserver.sql
```

The SQL login keeps the demo simple. In production, prefer Microsoft Entra authentication.

For PostgreSQL, use `psql -v ON_ERROR_STOP=1` with `sslmode=verify-full`.
