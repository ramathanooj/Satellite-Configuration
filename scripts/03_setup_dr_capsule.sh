#!/bin/bash
# Reference commands for DR Capsule Firewall & Installation
# Run Part A on Satellite Server; Part B on Capsule Server.

SATELLITE_FQDN="<satellite.example.com>"
CAPSULE_FQDN="<capsule.example.com>"
OAUTH_KEY="<OAUTH_CONSUMER_KEY>"
OAUTH_SECRET="<OAUTH_CONSUMER_SECRET>"

# --- PART A: Run on Primary Satellite Server ---
# mkdir -p /root/capsule_cert
# capsule-certs-generate --foreman-proxy-fqdn "$CAPSULE_FQDN" \
#   --certs-tar "/root/capsule_cert/${CAPSULE_FQDN}-certs.tar"
# scp "/root/capsule_cert/${CAPSULE_FQDN}-certs.tar" "root@${CAPSULE_FQDN}:/root/"

# --- PART B: Run on DR Capsule Server ---
echo "--- Configuring Capsule Firewall Ports ---"
firewall-cmd \
  --add-port="53/udp" --add-port="53/tcp" \
  --add-port="67/udp" \
  --add-port="69/udp" \
  --add-port="80/tcp" --add-port="443/tcp" \
  --add-port="5647/tcp" \
  --add-port="8000/tcp" --add-port="9090/tcp" \
  --add-port="8140/tcp"
firewall-cmd --runtime-to-permanent

echo "--- Installing Capsule ---"
satellite-installer \
  --scenario capsule \
  --certs-tar-file "/root/${CAPSULE_FQDN}-certs.tar" \
  --foreman-proxy-register-in-foreman "true" \
  --foreman-proxy-foreman-base-url "https://${SATELLITE_FQDN}" \
  --foreman-proxy-trusted-hosts "$SATELLITE_FQDN" \
  --foreman-proxy-trusted-hosts "$CAPSULE_FQDN" \
  --foreman-proxy-oauth-consumer-key "$OAUTH_KEY" \
  --foreman-proxy-oauth-consumer-secret "$OAUTH_SECRET"
