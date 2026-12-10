# 01. Prerequisites & OS Preparation

## System Requirements
* **Operating System:** Red Hat Enterprise Linux 8.9 (64-bit Server Edition)
* **Compute:** Minimum 8-core CPU and 32 GB RAM
* **Storage:** Minimum 1 TB disk space
* **Network & Time:** Forward/reverse DNS configured, HTTP proxy access (if applicable), and NTP (`chronyd`) synchronized[cite: 8, 9, 11, 15]

## Step-by-Step OS Preparation

1. **Configure HTTP Proxy (if behind a corporate proxy):**
   ```bash
   subscription-manager config --server.proxy_hostname="<PROXY_IP>" --server.proxy_port="<PROXY_PORT>"

2. **Register with Red Hat Subscription Management (RHSM):**
    ```bash
    subscription-manager register
3. **Find and Attach the Satellite Infrastructure Subscription:**
    ```bash
    subscription-manager list --available --all 
    subscription-manager attach --pool="<YOUR_SATELLITE_POOL_ID>"
4. **Configure Required RHEL 8 & Satellite 6.14 Repositories:**
    ```bash
    subscription-manager repos --disable "*"
    subscription-manager repos \
      --enable=rhel-8-for-x86_64-baseos-rpms \
      --enable=rhel-8-for-x86_64-appstream-rpms \
      --enable=satellite-6.14-for-rhel-8-x86_64-rpms \
      --enable=satellite-maintenance-6.14-for-rhel-8-x86_64-rpms

    dnf module enable -y satellite:el8
5. **Update Packages & Synchronize System Clock (chronyd):**
    ```bash
    dnf update -y
    dnf install -y chrony
    systemctl enable --now chronyd
    chronyc sources
    ```[cite: 11, 12, 13, 14, 15]
