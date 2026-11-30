resource "google_secret_manager_secret" "external_service_secret" {
  project   = var.project_id
  secret_id = var.secret_id
  labels    = merge({ env = var.environment, managed_by = "terraform" }, var.labels)

  replication {
    auto {}
  }
}
