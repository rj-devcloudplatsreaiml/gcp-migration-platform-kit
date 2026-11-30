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

variable "external_endpoint_host" {
  description = "External service endpoint hostname (for example AWS Marketplace Elasticsearch)"
  type        = string
}

variable "external_endpoint_port" {
  description = "External service TCP port"
  type        = number
  default     = 443
}

variable "secret_id" {
  description = "Secret Manager secret ID storing external endpoint credentials"
  type        = string
}

variable "labels" {
  description = "Standard GCP resource labels"
  type        = map(string)
  default     = {}
}
