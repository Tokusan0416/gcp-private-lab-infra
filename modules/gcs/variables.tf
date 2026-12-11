variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "buckets" {
  description = "Map of bucket name to config"
  type = map(object({
    location      = string
    storage_class = optional(string, "STANDARD")
  }))
}

variable "labels" {
  description = "Labels to apply to all buckets"
  type        = map(string)
  default     = {}
}
