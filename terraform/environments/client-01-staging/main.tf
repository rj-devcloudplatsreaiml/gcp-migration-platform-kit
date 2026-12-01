locals {
  environment = "staging"
  common_labels = {
    workload = "client-01"
    wave     = "wave-2"
  }
}

module "project_factory" {
  source = "../../modules/org-project-factory"

  project_id  = var.project_id
  environment = local.environment
  region      = var.region
  labels      = local.common_labels
}

module "network" {
  source = "../../modules/network-security"

  project_id    = var.project_id
  environment   = local.environment
  region        = var.region
  network_name  = "client-01-staging-vpc"
  subnet_cidr   = var.subnet_cidr
  pods_cidr     = var.pods_cidr
  services_cidr = var.services_cidr
  labels        = local.common_labels

  depends_on = [module.project_factory]
}

module "artifact_registry" {
  source = "../../modules/artifact-registry"

  project_id    = var.project_id
  environment   = local.environment
  region        = var.region
  repository_id = "client-01-staging-apps"
  labels        = local.common_labels

  depends_on = [module.project_factory]
}

module "gke" {
  source = "../../modules/gke-cluster"

  project_id             = var.project_id
  environment            = local.environment
  region                 = var.region
  cluster_name           = "client-01-staging-gke"
  network_id             = module.network.vpc_id
  subnetwork_id          = module.network.subnet_id
  machine_type           = "e2-standard-4"
  min_node_count         = 1
  max_node_count         = 3
  master_ipv4_cidr_block = var.master_ipv4_cidr_block
  labels                 = local.common_labels
}

module "external_elasticsearch" {
  source = "../../modules/connectivity-external"

  project_id             = var.project_id
  environment            = local.environment
  region                 = var.region
  external_endpoint_host = var.es_endpoint_host
  external_endpoint_port = 443
  secret_id              = "aws-es-credentials-staging"
  labels                 = local.common_labels

  depends_on = [module.project_factory]
}
