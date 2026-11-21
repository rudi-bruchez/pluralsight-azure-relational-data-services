$ErrorActionPreference = "Stop"
# Run only after reviewing the resource configuration and cost.
if ([string]::IsNullOrWhiteSpace($env:COURSE_SUBSCRIPTION)) { throw "Set COURSE_SUBSCRIPTION" }
if ([string]::IsNullOrWhiteSpace($env:COURSE_CLIENT_IP)) { throw "Set COURSE_CLIENT_IP" }
if ([string]::IsNullOrWhiteSpace($env:COURSE_GROUP)) { throw "Set COURSE_GROUP" }
if ([string]::IsNullOrWhiteSpace($env:COURSE_PG_PASSWORD)) { throw "Set COURSE_PG_PASSWORD" }
if ([string]::IsNullOrWhiteSpace($env:COURSE_PG_SERVER)) { throw "Set COURSE_PG_SERVER" }
& az postgres flexible-server create `
  --resource-group $env:COURSE_GROUP `
  --name $env:COURSE_PG_SERVER `
  --location francecentral `
  --version 18 `
  --tier GeneralPurpose `
  --sku-name Standard_D2ds_v5 `
  --storage-size 32 `
  --backup-retention 7 `
  --geo-redundant-backup Disabled `
  --zonal-resiliency Enabled `
  --public-access $env:COURSE_CLIENT_IP `
  --admin-user courseadmin `
  --admin-password $env:COURSE_PG_PASSWORD `
  --subscription $env:COURSE_SUBSCRIPTION `
  --output none
if ($LASTEXITCODE -ne 0) { throw "Azure CLI operation failed" }
