variable "project_id" {
  description = "Target GCP project ID"
  type        = string
}

variable "environment" {
  description = "Environment identifier (staging, uat, prod)"
  type        = string

  validation {
    condition     = contains(["staging", "uat", "prod"], var.environment)
    error_message = "Environment must be one of: staging, uat, prod."
  }
}

variable "region" {
  description = "Primary GCP region"
  type        = string
  default     = "asia-south1"
}

variable "cluster_name" {
  description = "GKE cluster name"
  type        = string
}

variable "network_id" {
  description = "Target VPC network ID"
  type        = string
}

variable "subnetwork_id" {
  description = "Target subnetwork ID"
  type        = string
}

variable "machine_type" {
  description = "Default node pool VM machine type"
  type        = string
  default     = "e2-standard-4"
}

variable "min_node_count" {
  description = "Minimum nodes per zone"
  type        = number
  default     = 1
}

variable "max_node_count" {
  description = "Maximum nodes per zone"
  type        = number
  default     = 3
}

variable "master_ipv4_cidr_block" {
  description = "Private control plane /30 CIDR block"
  type        = string
  default     = "172.16.0.0/28"
}

variable "labels" {
  description = "Standard GCP resource labels"
  type        = map(string)
  default     = {}
}
