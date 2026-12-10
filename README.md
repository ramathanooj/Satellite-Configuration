# Red Hat Satellite 6.14 Deployment & DR Architecture

Standard Operating Procedures (SOPs) and helper shell scripts for deploying **Red Hat Satellite 6.14** on RHEL 8.9, configuring a Disaster Recovery (DR) Capsule server, and managing lifecycle content views and host patching across DC & DR environments[cite: 6, 8, 21, 25].

## Architecture Overview
* **Primary Satellite Server:** RHEL 8.9 (x86_64) — DC Environment[cite: 6, 8]
* **Capsule Server:** RHEL 8.9 (x86_64) — DR Environment[cite: 8, 21]
* **Lifecycle Environments:** `Library` → `UAT` → `NFR` → `DC-Prod` / `DR-Prod`[cite: 25]
* **Supported Client OS:** RHEL 7, RHEL 8, RHEL 9[cite: 20, 25]

## Prerequisites
* **OS:** Red Hat Enterprise Linux 8.9 (64-bit)[cite: 8]
* **Compute:** Minimum 8-core CPU, 32 GB RAM[cite: 9]
* **Storage:** Minimum 1 TB disk space[cite: 9]
* **Network:** Forward/reverse DNS configured, HTTP proxy access (if air-gapped/restricted), and NTP (`chronyd`) synced[cite: 11, 15].

## Quick Start
1. Review and update environment variables in the scripts under `scripts/`.
2. Run `scripts/01_prepare_satellite_node.sh` on the primary Satellite host to configure proxy, subscriptions, repos, and NTP[cite: 11, 12, 14, 15].
3. Run `scripts/02_install_satellite.sh` to execute `satellite-installer`[cite: 16].
4. Import your Red Hat Subscription Manifest via the Web UI (`Content > Subscriptions > Manage Manifest`)[cite: 17].
5. Run `scripts/03_setup_dr_capsule.sh` to generate certs and deploy the DR Capsule[cite: 21, 22, 23].

## Documentation
* [Prerequisites & OS Preparation](docs/01-prerequisites-and-os-prep.md)
* [Satellite Server Installation](docs/02-satellite-server-install.md)
* [DR Capsule Configuration](docs/03-dr-capsule-setup.md)
* [Content Views, Activation Keys & Patching](docs/04-content-and-host-management.md)
