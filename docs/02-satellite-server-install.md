# 02. Satellite Server Installation

## 1. Install the Satellite Package
Ensure all repositories from Step 01 are enabled, then install the core Satellite package:
```bash
dnf install -y satellite
```
## 2. Run satellite-installer
Execute the installer with your organization, location, and initial admin credentials:
```bash
satellite-installer --scenario satellite \
  --foreman-initial-organization "<YOUR_ORGANIZATION>" \
  --foreman-initial-location "<YOUR_LOCATION>" \
  --foreman-initial-admin-username "<ADMIN_USERNAME>" \
  --foreman-initial-admin-password "<ADMIN_PASSWORD>"
```
Verification: The installer completes with 
```markdown
Success! Satellite is running at https://<satellite_fqdn>.
