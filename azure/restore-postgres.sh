#!/usr/bin/env bash
set -euo pipefail
# Run only after reviewing the resource configuration and cost.
: "${COURSE_SUBSCRIPTION:?Set COURSE_SUBSCRIPTION}"
: "${COURSE_GROUP:?Set COURSE_GROUP}"
: "${COURSE_PG_RECOVERED:?Set COURSE_PG_RECOVERED}"
: "${COURSE_PG_SERVER:?Set COURSE_PG_SERVER}"
: "${COURSE_RESTORE_UTC:?Set COURSE_RESTORE_UTC}"
az postgres flexible-server restore \
  --resource-group "$COURSE_GROUP" \
  --source-server "$COURSE_PG_SERVER" \
  --name "$COURSE_PG_RECOVERED" \
  --restore-time "$COURSE_RESTORE_UTC" \
  --subscription "$COURSE_SUBSCRIPTION" \
  --output none
