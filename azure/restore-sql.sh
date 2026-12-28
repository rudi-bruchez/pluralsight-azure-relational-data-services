#!/usr/bin/env bash
set -euo pipefail
# Run only after reviewing the resource configuration and cost.
: "${COURSE_SUBSCRIPTION:?Set COURSE_SUBSCRIPTION}"
: "${COURSE_GROUP:?Set COURSE_GROUP}"
: "${COURSE_RESTORE_UTC:?Set COURSE_RESTORE_UTC}"
: "${COURSE_SQL_SERVER:?Set COURSE_SQL_SERVER}"
az sql db restore \
  --resource-group "$COURSE_GROUP" \
  --server "$COURSE_SQL_SERVER" \
  --name LuminaQuantRecoveryLab \
  --dest-name LuminaQuantRecovered \
  --zone-redundant false \
  --time "$COURSE_RESTORE_UTC" \
  --subscription "$COURSE_SUBSCRIPTION" \
  --output none
