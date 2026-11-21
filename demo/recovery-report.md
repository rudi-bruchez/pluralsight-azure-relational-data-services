# LuminaQuant recovery report

Fill this from an actual Azure rehearsal. Keep the command output and UTC timestamps with the report; never copy the local rehearsal's timing into an Azure result.

| Field | Azure SQL Database | PostgreSQL flexible server |
| --- | --- | --- |
| Region, service tier, SKU and version |  |  |
| Source resource ID |  |  |
| Source backup retention and redundancy |  |  |
| Last committed booking ID before incident |  |  |
| Observed UTC timestamp of the live marker (not exact commit time) |  |  |
| UTC incident declaration time |  |  |
| UTC requested restore point |  |  |
| UTC restore request time |  |  |
| Restored resource ID |  |  |
| UTC first successful application query |  |  |
| Last recovered booking ID |  |  |
| Committed bookings absent after restore |  |  |
| Observed data-loss interval |  |  |
| Observed recovery interval |  |  |
| Scenario RPO target: 15 minutes | Pass / fail / unmeasured | Pass / fail / unmeasured |
| Scenario RTO target: 90 minutes | Pass / fail / unmeasured | Pass / fail / unmeasured |

Document any reconnection or name-swap steps in the incident log. A restored database or server existing is not yet proof that the application can query it.

If the only live marker is absent, leave the time-based RPO unmeasured. Synthetic historical row timestamps are not recovered live commit times. Record a temporal loss interval only when the relevant observed live markers support it.
