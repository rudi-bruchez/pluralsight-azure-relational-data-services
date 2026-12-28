$ErrorActionPreference = "Stop"
# Run only after reviewing the resource configuration and cost.
if ([string]::IsNullOrWhiteSpace($env:COURSE_SUBSCRIPTION)) { throw "Set COURSE_SUBSCRIPTION" }
if ([string]::IsNullOrWhiteSpace($env:COURSE_GROUP)) { throw "Set COURSE_GROUP" }
if ([string]::IsNullOrWhiteSpace($env:COURSE_SQL_SERVER)) { throw "Set COURSE_SQL_SERVER" }
& az sql db create `
  --resource-group $env:COURSE_GROUP `
  --server $env:COURSE_SQL_SERVER `
  --name LuminaQuantRecoveryLab `
  --edition GeneralPurpose `
  --family Gen5 `
  --capacity 2 `
  --compute-model Provisioned `
  --zone-redundant false `
  --backup-storage-redundancy Zone `
  --subscription $env:COURSE_SUBSCRIPTION `
  --output none
if ($LASTEXITCODE -ne 0) { throw "Azure CLI operation failed" }
