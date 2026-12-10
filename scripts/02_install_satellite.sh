#!/bin/bash
# Runs the initial Satellite 6.14 configuration
set -euo pipefail

ORG_NAME="<YOUR_ORGANIZATION>"
LOCATION_NAME="<YOUR_LOCATION>"
ADMIN_USER="<ADMIN_USERNAME>"
ADMIN_PASS="<ADMIN_PASSWORD>"

satellite-installer --scenario satellite \
  --foreman-initial-organization "$ORG_NAME" \
  --foreman-initial-location "$LOCATION_NAME" \
  --foreman-initial-admin-username "$ADMIN_USER" \
  --foreman-initial-admin-password "$ADMIN_PASS"
