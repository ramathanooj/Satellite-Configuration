# 03. DR Capsule Server Configuration

A Capsule server mirrors content from the primary Satellite Server to a Disaster Recovery (DR) site so local hosts download packages over the local LAN instead of across the WAN[cite: 21].

## Phase 1: Generate Certificates on the Primary Satellite Server
Run these commands as `root` on the **Primary Satellite Server**:

```bash
mkdir -p /root/capsule_cert

capsule-certs-generate \
  --foreman-proxy-fqdn "<capsule_fqdn>" \
  --certs-tar "/root/capsule_cert/<capsule_fqdn>-certs.tar"
```

Copy the certificate bundle to the DR Capsule host
```bash
scp /root/capsule_cert/<capsule_fqdn>-certs.tar root@<capsule_fqdn>:/root/
```

Note the OAuth Consumer Key and Secret printed in the output you will need them in Phase 2.
## Phase 2: Prepare & Install the DR Capsule Server
Run these commands as root on the DR Capsule Server (RHEL 8.9):
### 1. Install Satellite CA consumer RPM & register to Satellite
```bash
yum -y localinstall http://<satellite_fqdn>/pub/katello-ca-consumer-latest.noarch.rpm
subscription-manager register --org "<ORG_NAME>" --activationkey="satellite-capsule"
```
### 2. Enable required Capsule repositories & module
```
subscription-manager repos --disable "*"
subscription-manager repos \
  --enable=rhel-8-for-x86_64-baseos-rpms \
  --enable=rhel-8-for-x86_64-appstream-rpms \
  --enable=satellite-capsule-6.14-for-rhel-8-x86_64-rpms \
  --enable=satellite-maintenance-6.14-for-rhel-8-x86_64-rpms
```
```
dnf module enable -y satellite-capsule:el8
dnf update -y
dnf install -y satellite-capsule
```
### 3. Open required firewall ports
```
firewall-cmd \
  --add-port="53/udp" --add-port="53/tcp" \
  --add-port="67/udp" \
  --add-port="69/udp" \
  --add-port="80/tcp" --add-port="443/tcp" \
  --add-port="5647/tcp" \
  --add-port="8000/tcp" --add-port="9090/tcp" \
  --add-port="8140/tcp"
firewall-cmd --runtime-to-permanent
```
### 4. Run the Capsule installer
```
satellite-installer \
  --scenario capsule \
  --certs-tar-file "/root/<capsule_fqdn>-certs.tar" \
  --foreman-proxy-register-in-foreman "true" \
  --foreman-proxy-foreman-base-url "https://<satellite_fqdn>" \
  --foreman-proxy-trusted-hosts "<satellite_fqdn>" \
  --foreman-proxy-trusted-hosts "<capsule_fqdn>" \
  --foreman-proxy-oauth-consumer-key "<OAUTH_CONSUMER_KEY>" \
  --foreman-proxy-oauth-consumer-secret "<OAUTH_CONSUMER_SECRET>"
```
Verification: The installer finishes with ```Success! Capsule is running at https://<capsule_fqdn>:9090``` 
Finally, go to Infrastructure > Capsules in the Satellite GUI and assign your DR Lifecycle Environments (e.g., DR-Prod) to the Capsule.
