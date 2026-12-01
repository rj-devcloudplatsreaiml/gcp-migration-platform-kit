# GCP Migration Platform Kit (staging, uat, prod)

15 GCP environments (Flagship and client-01 through client-06 across staging, uat, and prod) in asia-south1.

## Execution
1. Run terraform fmt -check -recursive terraform/ and validate each environment under terraform/environments/.
2. Configure remote GCS backend (terraform/backend.tf.example) and local terraform.tfvars (ignored by .gitignore).
3. Run Ansible preflight and connectivity checks for staging, then uat, then prod.
4. Execute terraform plan and apply by wave (staging -> uat -> prod) and follow migration/cutover-runbook.md, security/secret-manager-checklist.md, discovery/mongodb-cutover-checklist.md, and kubernetes/app-deployment-template.yaml.
