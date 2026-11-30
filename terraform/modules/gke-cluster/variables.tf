variable "project_id" {
  description = "Target GCP project ID"
  type        = string
}

variable "environment" {
  description = "Environment identifier (dev, staging, prod)"
  type        = string
}

variable "labels" {
  description = "Standard GCP resource labels"
  type        = map(string)
  default     = {}
}
