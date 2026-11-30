# GCP Project, GKE Cluster & Wave Sizing Matrix

## 1. Environments in Scope
- Target environments are strictly staging, uat, and prod across Flagship and active clients.
- Lock exact project, GKE cluster, and node pool counts in D1 (Discovery Report).

## 2. GKE Cluster Count Validation
- Baseline Expectation: Tentatively 12-15 GKE clusters (internal-facing and/or client-facing per applicable project).
- Discovery Check: Confirm whether any high cluster count references in discovery refer to pods, workloads, or namespaces rather than standalone clusters.

## 3. Migration Wave Order
1. Wave 0: Org/folder structure, target projects, IAM, VPCs, firewall/NAT, Cloud Armor, VPC-SC, Artifact Registry, baseline GKE clusters, GitLab CI/CD templates.
2. Wave 1: Flagship Product (4 modules + ~16 DaaS services) across staging -> uat -> prod, MongoDB migration, and AWS Elasticsearch connectivity verification.
3. Waves 2-7: Active Clients across staging -> uat -> isolated prod per wave, with runbooks, validation checklists, cutover/rollback plans, and UAT sign-off per wave.
