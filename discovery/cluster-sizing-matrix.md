# GCP Project, GKE Cluster & Wave Sizing Matrix

## 1. Target GCP Project Structure (15 Projects)
- Flagship Product (3 projects): dev, staging (isolated from prod), prod
- Active Clients 1-6 (12 projects): 1 non-prod project + 1 isolated prod project per active client
- Total: 15 projects (extra projects or inactive clients require change request)

## 2. GKE Cluster Count Validation
- Baseline Expectation: Tentatively 12-15 GKE clusters (internal-facing and/or client-facing per applicable project).
- Discovery Check: Validate the "788 Kubernetes clusters" reference in discovery (confirm whether it refers to pods/workloads/namespaces rather than standalone clusters).
- Lock-In Rule: Finalize exact cluster and node pool counts in D1 (Discovery Report).

## 3. Migration Wave Order
1. Wave 0: Org/folder structure, 15 projects, IAM, VPCs, firewall/NAT, Cloud Armor, VPC-SC, Artifact Registry, baseline GKE clusters, GitLab CI/CD templates.
2. Wave 1: Flagship Product (4 modules + ~16 DaaS services) across Dev -> Staging -> Prod, MongoDB migration, and AWS Elasticsearch connectivity verification.
3. Waves 2-7: Active Clients 1-6 (non-prod first, then isolated prod per wave), with runbooks, validation checklists, cutover/rollback plans, and UAT sign-off per wave.
