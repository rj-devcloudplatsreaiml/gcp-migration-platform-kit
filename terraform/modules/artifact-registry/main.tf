resource "google_artifact_registry_repository" "docker_repo" {
  location      = var.region
  project       = var.project_id
  repository_id = var.repository_id
  description   = "Container images for ${var.environment}"
  format        = "DOCKER"
  labels        = merge({ env = var.environment, managed_by = "terraform" }, var.labels)

  cleanup_policies {
    id     = "keep-recent-images"
    action = "KEEP"

    most_recent_versions {
      keep_count = 15
    }
  }
}
