# GCP Migration Cutover Runbook (staging, uat, prod)

## 1. Environment Scope
- Active environments: `staging`, `uat`, `prod` only.
- Target estate: Flagship and `client-01` through `client-06` across `staging`, `uat`, and `prod`.

## 2. Pre-Apply Checks
1. Confirm **Terraform Validate** passed on `main` in GitHub Actions.
2. Set `gcloud auth application-default login` and verify active project/account (`gcloud auth list`).
3. Replace placeholder values in `terraform.tfvars` (`project_id`, `region`, `es_endpoint_host`) without committing secrets.

## 3. Rollout Order
1. **staging**: Run `terraform plan` and `terraform apply`, then run `ansible-playbook -i ansible/inventories/staging/hosts.ini ansible/playbooks/platform_preflight.yml`.
2. **uat**: Repeat `terraform plan` / `terraform apply` and run `ansible-playbook -i ansible/inventories/uat/hosts.ini ansible/playbooks/es_connectivity_check.yml`.
3. **prod**: Run `terraform plan` with co-lead review, apply, and verify GKE cluster health, Artifact Registry, and Secret Manager entries.
