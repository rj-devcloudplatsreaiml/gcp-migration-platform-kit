output "vpc_name" {
  value = module.network.vpc_name
}

output "artifact_registry_url" {
  value = module.artifact_registry.repository_url
}

output "gke_cluster_name" {
  value = module.gke.cluster_name
}

output "es_secret_name" {
  value = module.external_elasticsearch.secret_name
}
