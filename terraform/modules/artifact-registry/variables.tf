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

variable "repository_id" {
  description = "Artifact Registry Docker repository ID"
  type        = string
}

variable "labels" {
  description = "Standard GCP resource labels"
  type        = map(string)
  default     = {}
}
