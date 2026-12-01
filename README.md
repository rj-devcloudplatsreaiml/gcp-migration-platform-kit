# ☁️ GCP Migration Platform Kit (`staging` • `uat` • `prod`)

🏗️ Infrastructure-as-code, ⚙️ automation, and 🛡️ cutover runbooks for migrating **15 GCP environments** (**Flagship** and **client-01** through **client-06** across **staging**, **uat**, and **prod**) in `asia-south1`.

## 🌐 Environments & Scope
- 🎯 **Active Environments**: `staging`, `uat`, and `prod` only.
- 📦 **15 Environment Roots (`terraform/environments/`)**:
  - 🚀 `flagship-staging`, `flagship-uat`, `flagship-prod`
  - 🏢 `client-01-staging` through `client-06-staging`
  - 🧪 `client-01-uat` through `client-06-uat`
  - 🛡️ `client-01-prod` through `client-06-prod`

## 🗂️ Repository Structure
- 🧱 `terraform/modules/`: `org-project-factory`, `network-security`, `artifact-registry`, `gke-cluster`, and `connectivity-external`
- 🌍 `terraform/environments/`: All 15 environment root configurations with non-overlapping CIDRs and `terraform.tfvars.example`
- 🪣 `terraform/backend.tf.example`: Remote GCS state backend template
- 🔄 `.github/workflows/terraform-validate.yml` & `.gitlab-ci.yml`: CI validation pipelines
- 🤖 `ansible/inventories/` & `ansible/playbooks/`: Environment inventories, `platform_preflight.yml`, and `es_connectivity_check.yml`
- 📋 `migration/cutover-runbook.md`: Wave rollout runbook (`staging` -> `uat` -> `prod`)
- 🔐 `security/secret-manager-checklist.md`: Secret Manager (`aws-es-credentials-<env>`) and IAM verification checklist
- 🍃 `discovery/mongodb-cutover-checklist.md`: Pre-cutover, sync/lag, and post-cutover verification checklist
- ☸️ `kubernetes/app-deployment-template.yaml`: Baseline GKE `Deployment` template

## 🚀 How to Execute in a Migration Project

### 1️⃣ Format & Offline Validate All Environments
Run:
  terraform fmt -check -recursive terraform/
  for env_dir in terraform/environments/*; do
    terraform -chdir="$env_dir" init -backend=false >/dev/null
    terraform -chdir="$env_dir" validate
  done

### 2️⃣ Configure Remote State & Local Variables
1. 🪣 Copy `terraform/backend.tf.example` and set your GCS state `bucket` and environment `prefix`.
2. 🔒 Copy `terraform.tfvars.example` to `terraform.tfvars` inside each target environment directory (ignored by `.gitignore`) and fill in real `project_id`, `region`, and `es_endpoint_host` values.

### 3️⃣ Run Ansible Preflight & Connectivity Checks
Run:
  ansible-playbook -i ansible/inventories/staging/hosts.ini ansible/playbooks/platform_preflight.yml --check
  ansible-playbook -i ansible/inventories/staging/hosts.ini ansible/playbooks/es_connectivity_check.yml --check

Repeat against `uat` and `prod` inventories as each wave runs.

### 4️⃣ Execute Rollout by Wave (`staging` -> `uat` -> `prod`)
1. 🔑 Authenticate to GCP (`gcloud auth application-default login`) and set/verify the target project.
2. 🏗️ Run `terraform init`, `terraform plan`, and `terraform apply` for `staging` first, then `uat`, then `prod`.
3. ✅ Complete `security/secret-manager-checklist.md`, `discovery/mongodb-cutover-checklist.md`, and `migration/cutover-runbook.md`, then deploy workloads using `kubernetes/app-deployment-template.yaml`.
