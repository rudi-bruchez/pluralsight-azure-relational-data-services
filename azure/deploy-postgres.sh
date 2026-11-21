#!/usr/bin/env bash
set -euo pipefail
# Run only after reviewing the resource configuration and cost.
: "${COURSE_SUBSCRIPTION:?Set COURSE_SUBSCRIPTION}"
: "${COURSE_CLIENT_IP:?Set COURSE_CLIENT_IP}"
: "${COURSE_GROUP:?Set COURSE_GROUP}"
: "${COURSE_PG_PASSWORD:?Set COURSE_PG_PASSWORD}"
: "${COURSE_PG_SERVER:?Set COURSE_PG_SERVER}"
az postgres flexible-server create \
  --resource-group "$COURSE_GROUP" \
  --name "$COURSE_PG_SERVER" \
  --location francecentral \
  --version 18 \
  --tier GeneralPurpose \
  --sku-name Standard_D2ds_v5 \
  --storage-size 32 \
  --backup-retention 7 \
  --geo-redundant-backup Disabled \
  --zonal-resiliency Enabled \
  --public-access "$COURSE_CLIENT_IP" \
  --admin-user courseadmin \
  --admin-password "$COURSE_PG_PASSWORD" \
  --subscription "$COURSE_SUBSCRIPTION" \
  --output none
