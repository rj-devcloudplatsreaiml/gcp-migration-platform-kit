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

variable "network_name" {
  description = "VPC network name"
  type        = string
}

variable "subnet_cidr" {
  description = "Primary IPv4 CIDR for the workload subnet"
  type        = string
}

variable "pods_cidr" {
  description = "Secondary IPv4 CIDR for GKE pods"
  type        = string
}

variable "services_cidr" {
  description = "Secondary IPv4 CIDR for GKE services"
  type        = string
}

variable "labels" {
  description = "Standard GCP resource labels"
  type        = map(string)
  default     = {}
}
