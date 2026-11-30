# Migration Wave Runbook Template

- Wave Name / Client:
- Target GCP Project(s):
- Environment (staging / uat / prod):
- Maintenance Window:
- Primary Engineer / Backup:
- Client Approver / UAT Owner:

## Pre-Flight Checks
- [ ] Terraform state locked and applied cleanly
- [ ] GKE nodes healthy, Workload Identity bound, Network Policies active
- [ ] Hardened container images tagged and pushed in Artifact Registry
- [ ] GitLab CI/CD security gates passed (secret detection, SAST, dependency/image scan)
- [ ] MongoDB backup verified and target DB health confirmed
- [ ] AWS Elasticsearch connectivity/allowlisting and secrets verified (no DB migration)

## Cutover Steps
1. Freeze non-essential deployments and record baseline metrics.
2. Execute final MongoDB sync/restore and run data/checksum verification.
3. Deploy workloads to target GKE namespaces and verify health probes.
4. Cut over traffic/DNS and run smoke tests (and complete UAT sign-off prior to prod).

## Rollback Trigger & Steps
- Trigger: Data mismatch, critical outage, or failed health checks.
- Action: Revert traffic/DNS to prior environment, halt target writes, verify source DB state, and document incident steps.
