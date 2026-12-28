#!/usr/bin/env bash
set -euo pipefail
# Run only after reviewing the resource configuration and cost.
: "${COURSE_SUBSCRIPTION:?Set COURSE_SUBSCRIPTION}"
: "${COURSE_GROUP:?Set COURSE_GROUP}"
: "${COURSE_SQL_SERVER:?Set COURSE_SQL_SERVER}"
az sql db create \
  --resource-group "$COURSE_GROUP" \
  --server "$COURSE_SQL_SERVER" \
  --name LuminaQuantRecoveryLab \
  --edition GeneralPurpose \
  --family Gen5 \
  --capacity 2 \
  --compute-model Provisioned \
  --zone-redundant false \
  --backup-storage-redundancy Zone \
  --subscription "$COURSE_SUBSCRIPTION" \
  --output none
