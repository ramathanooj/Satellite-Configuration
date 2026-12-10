#!/bin/bash
# Prepares a RHEL 8.9 host for Red Hat Satellite 6.14 installation
set -euo pipefail

PROXY_HOST="<YOUR_PROXY_IP>"
PROXY_PORT="<YOUR_PROXY_PORT>"
POOL_ID="<YOUR_SATELLITE_SUBSCRIPTION_POOL_ID>"

echo "--- 1. Configuring HTTP Proxy in RHSM ---"
subscription-manager config --server.proxy_hostname="$PROXY_HOST" --server.proxy_port="$PROXY_PORT"

echo "--- 2. Registering System to Red Hat Subscription Management ---"
subscription-manager register

echo "--- 3. Attaching Satellite Infrastructure Subscription ---"
subscription-manager attach --pool="$POOL_ID"

echo "--- 4. Configuring Repositories ---"
subscription-manager repos --disable "*"
subscription-manager repos \
  --enable=rhel-8-for-x86_64-baseos-rpms \
  --enable=rhel-8-for-x86_64-appstream-rpms \
  --enable=satellite-6.14-for-rhel-8-x86_64-rpms \
  --enable=satellite-maintenance-6.14-for-rhel-8-x86_64-rpms

dnf module enable -y satellite:el8

echo "--- 5. Updating OS & Installing Satellite Packages ---"
dnf update -y
dnf install -y satellite chrony

echo "--- 6. Enabling Time Synchronization (chronyd) ---"
systemctl enable --now chronyd
chronyc sources

echo "Node preparation complete. Proceed to 02_install_satellite.sh."
