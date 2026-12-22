Notes and files for my homelab

## Log
**2026-12-21:** Set up OpenTofu IaC to create a new VM (in this case for DNS services in the homelab and OpenShift cluster). Decided to version control this IaC for future repeatibility and also to roll back in case of mistakes.
### 2026-12-22
- Got `dns01` working now as my new DNS server for the cluster and homelab network.
- `dns01` is running Rocky Linux 10, and the DNS service is **BIND**.