variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "location" {
  description = "BigQuery dataset location"
  type        = string
  default     = "asia-northeast1"
}

variable "datasets" {
  description = "Map of dataset_id to dataset config"
  type = map(object({
    description                 = string
    default_table_expiration_ms = optional(number, null)
  }))
}

variable "labels" {
  description = "Labels to apply to datasets"
  type        = map(string)
  default     = {}
}
