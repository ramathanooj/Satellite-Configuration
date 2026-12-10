# Content Views, Activation Keys & Host Patching

## 1. Sync Plans & Repositories
1. Navigate to **Content > Red Hat Repositories** and enable BaseOS and AppStream RPMs for target RHEL versions (RHEL 7, 8, 9)[cite: 20].
2. Navigate to **Content > Sync Plans > Create Sync Plan** and configure a weekly sync schedule[cite: 21].

## 2. Content Views & Lifecycle Promotion
1. Navigate to **Content > Content Views > Create content view** (e.g., `RHEL7`, `RHEL8`, `RHEL9`)[cite: 25].
2. Add the respective Yum repositories under the **Yum Content** tab[cite: 25].
3. Click **Publish New Version** to publish to `Library`, then click **Promote** to push across lifecycle stages (`UAT` → `NFR` → `DC-Prod` / `DR-Prod`)[cite: 25, 26].

## 3. Activation Keys
Create Activation Keys under **Content > Activation Keys** mapping each Lifecycle Environment to its Content View (e.g., `dc-prod-el8` → `DC-Prod` / `RHEL8`, `dr-prod-el8` → `DR-Prod` / `RHEL8`)[cite: 26, 27].

## 4. Host Registration & Remote Execution (REX)
1. Navigate to **Hosts > Register Host**, select the Organization, Location, OS, Lifecycle Environment, and Activation Key, then click **Generate**[cite: 28, 29].
2. Run the generated `curl` registration command on the target RHEL host[cite: 29].
3. Copy the Satellite `foreman-proxy` SSH key to target VMs for Remote Execution[cite: 33]:
   ```bash
   ssh-copy-id -i ~foreman-proxy/.ssh/id_rsa_foreman_proxy.pub <service_account>@<target_host>
