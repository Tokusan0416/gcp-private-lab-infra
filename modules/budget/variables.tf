variable "billing_account_id" {
  description = "GCP Billing Account ID"
  type        = string
}

variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "project_number" {
  description = "GCP Project Number"
  type        = string
}

variable "display_name" {
  description = "Budget display name"
  type        = string
}

variable "budget_amount" {
  description = "Monthly budget amount"
  type        = number
}

variable "currency_code" {
  description = "Currency code (e.g. JPY, USD)"
  type        = string
  default     = "JPY"
}

variable "alert_thresholds" {
  description = "Alert threshold percentages (0.0 - 1.0)"
  type        = list(number)
  default     = [0.5, 0.8, 1.0]
}

variable "services" {
  description = "GCP service IDs to filter (empty = all services)"
  type        = list(string)
  default     = []
}

variable "notification_channels" {
  description = "Cloud Monitoring notification channel IDs"
  type        = list(string)
  default     = []
}
