#!/usr/bin/env bash
set -euo pipefail
# Run only after reviewing the resource configuration and cost.
: "${COURSE_SUBSCRIPTION:?Set COURSE_SUBSCRIPTION}"
: "${COURSE_ADMIN_ID:?Set COURSE_ADMIN_ID}"
: "${COURSE_ADMIN_NAME:?Set COURSE_ADMIN_NAME}"
: "${COURSE_CLIENT_IP:?Set COURSE_CLIENT_IP}"
: "${COURSE_GROUP:?Set COURSE_GROUP}"
: "${COURSE_SQL_SERVER:?Set COURSE_SQL_SERVER}"
az group create \
  --name "$COURSE_GROUP" \
  --location francecentral \
  --subscription "$COURSE_SUBSCRIPTION" \
  --output none
az sql server create \
  --resource-group "$COURSE_GROUP" \
  --name "$COURSE_SQL_SERVER" \
  --location francecentral \
  --enable-ad-only-auth \
  --external-admin-principal-type User \
  --external-admin-name "$COURSE_ADMIN_NAME" \
  --external-admin-sid "$COURSE_ADMIN_ID" \
  --subscription "$COURSE_SUBSCRIPTION" \
  --output none
az sql db create \
  --resource-group "$COURSE_GROUP" \
  --server "$COURSE_SQL_SERVER" \
  --name LuminaQuantFree \
  --edition GeneralPurpose \
  --family Gen5 \
  --capacity 2 \
  --compute-model Serverless \
  --use-free-limit \
  --free-limit-exhaustion-behavior AutoPause \
  --backup-storage-redundancy Local \
  --zone-redundant false \
  --subscription "$COURSE_SUBSCRIPTION" \
  --output none
az sql server firewall-rule create \
  --resource-group "$COURSE_GROUP" \
  --server "$COURSE_SQL_SERVER" \
  --name AuthoringMachine \
  --start-ip-address "$COURSE_CLIENT_IP" \
  --end-ip-address "$COURSE_CLIENT_IP" \
  --subscription "$COURSE_SUBSCRIPTION" \
  --output none
