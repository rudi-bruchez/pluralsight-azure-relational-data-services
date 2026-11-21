$ErrorActionPreference = "Stop"
# Run only after reviewing the resource configuration and cost.
if ([string]::IsNullOrWhiteSpace($env:COURSE_SUBSCRIPTION)) { throw "Set COURSE_SUBSCRIPTION" }
if ([string]::IsNullOrWhiteSpace($env:COURSE_GROUP)) { throw "Set COURSE_GROUP" }
if ([string]::IsNullOrWhiteSpace($env:COURSE_PG_RECOVERED)) { throw "Set COURSE_PG_RECOVERED" }
if ([string]::IsNullOrWhiteSpace($env:COURSE_PG_SERVER)) { throw "Set COURSE_PG_SERVER" }
if ([string]::IsNullOrWhiteSpace($env:COURSE_RESTORE_UTC)) { throw "Set COURSE_RESTORE_UTC" }
& az postgres flexible-server restore `
  --resource-group $env:COURSE_GROUP `
  --source-server $env:COURSE_PG_SERVER `
  --name $env:COURSE_PG_RECOVERED `
  --restore-time $env:COURSE_RESTORE_UTC `
  --subscription $env:COURSE_SUBSCRIPTION `
  --output none
if ($LASTEXITCODE -ne 0) { throw "Azure CLI operation failed" }
