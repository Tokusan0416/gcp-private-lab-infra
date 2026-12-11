variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "project_number" {
  description = "GCP Project Number"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
  default     = "asia-northeast1"
}

variable "billing_account_id" {
  description = "GCP Billing Account ID"
  type        = string
}

variable "budget_amount" {
  description = "Monthly budget amount"
  type        = number
  default     = 1000
}
