variable "project_id" {
  description = "client-02 prod GCP project ID"
  type        = string
}

variable "region" {
  description = "Primary GCP region"
  type        = string
  default     = "asia-south1"
}

variable "subnet_cidr" {
  description = "Primary subnet CIDR"
  type        = string
  default     = "10.90.0.0/20"
}

variable "pods_cidr" {
  description = "Secondary CIDR for GKE pods"
  type        = string
  default     = "10.91.0.0/16"
}

variable "services_cidr" {
  description = "Secondary CIDR for GKE services"
  type        = string
  default     = "10.92.0.0/20"
}

variable "master_ipv4_cidr_block" {
  description = "GKE private control plane /28 CIDR"
  type        = string
  default     = "172.16.90.0/28"
}

variable "es_endpoint_host" {
  description = "AWS Marketplace Elasticsearch Enterprise endpoint host"
  type        = string
}
