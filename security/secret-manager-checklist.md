# Secret Manager & External Connectivity Checklist (staging, uat, prod)

- [ ] Confirm environment is strictly `staging`, `uat`, or `prod`.
- [ ] Verify `aws-es-credentials-<env>` secret exists in Secret Manager for the target GCP project.
- [ ] Confirm GKE workload identity / service account has `roles/secretmanager.secretAccessor` only on the required secret.
- [ ] Verify `es_endpoint_host` resolves and is reachable over port `443` from the target environment's network/bastion.
- [ ] Ensure no raw credentials, `.tfvars` secret values, or service account JSON keys are committed to Git.
