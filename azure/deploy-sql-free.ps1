$ErrorActionPreference = "Stop"
# Run only after reviewing the resource configuration and cost.
if ([string]::IsNullOrWhiteSpace($env:COURSE_SUBSCRIPTION)) { throw "Set COURSE_SUBSCRIPTION" }
if ([string]::IsNullOrWhiteSpace($env:COURSE_CLIENT_IP)) { throw "Set COURSE_CLIENT_IP" }
if ([string]::IsNullOrWhiteSpace($env:COURSE_GROUP)) { throw "Set COURSE_GROUP" }
if ([string]::IsNullOrWhiteSpace($env:COURSE_SQL_PASSWORD)) { throw "Set COURSE_SQL_PASSWORD" }
if ([string]::IsNullOrWhiteSpace($env:COURSE_SQL_SERVER)) { throw "Set COURSE_SQL_SERVER" }
& az group create `
  --name $env:COURSE_GROUP `
  --location francecentral `
  --subscription $env:COURSE_SUBSCRIPTION `
  --output none
if ($LASTEXITCODE -ne 0) { throw "Azure CLI operation failed" }
& az sql server create `
  --resource-group $env:COURSE_GROUP `
  --name $env:COURSE_SQL_SERVER `
  --location francecentral `
  --admin-user luminaquantadmin `
  --admin-password $env:COURSE_SQL_PASSWORD `
  --subscription $env:COURSE_SUBSCRIPTION `
  --output none
if ($LASTEXITCODE -ne 0) { throw "Azure CLI operation failed" }
& az sql db create `
  --resource-group $env:COURSE_GROUP `
  --server $env:COURSE_SQL_SERVER `
  --name LuminaQuantFree `
  --edition GeneralPurpose `
  --family Gen5 `
  --capacity 2 `
  --compute-model Serverless `
  --use-free-limit `
  --free-limit-exhaustion-behavior AutoPause `
  --backup-storage-redundancy Local `
  --zone-redundant false `
  --subscription $env:COURSE_SUBSCRIPTION `
  --output none
if ($LASTEXITCODE -ne 0) { throw "Azure CLI operation failed" }
& az sql server firewall-rule create `
  --resource-group $env:COURSE_GROUP `
  --server $env:COURSE_SQL_SERVER `
  --name AuthoringMachine `
  --start-ip-address $env:COURSE_CLIENT_IP `
  --end-ip-address $env:COURSE_CLIENT_IP `
  --subscription $env:COURSE_SUBSCRIPTION `
  --output none
if ($LASTEXITCODE -ne 0) { throw "Azure CLI operation failed" }
