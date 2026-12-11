variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "service_accounts" {
  description = "Map of service account ID to config"
  type = map(object({
    display_name = string
    description  = optional(string, "")
  }))
}
