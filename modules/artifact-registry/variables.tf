variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "location" {
  description = "Repository location"
  type        = string
}

variable "repositories" {
  description = "Map of repository name to config"
  type = map(object({
    format      = optional(string, "DOCKER")
    description = optional(string, "")
  }))
}

variable "labels" {
  description = "Labels to apply to all repositories"
  type        = map(string)
  default     = {}
}
