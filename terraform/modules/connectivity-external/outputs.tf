output "secret_name" {
  description = "Secret Manager secret resource name"
  value       = google_secret_manager_secret.external_service_secret.name
}

output "external_target" {
  description = "Target hostname and port"
  value       = "${var.external_endpoint_host}:${var.external_endpoint_port}"
}
