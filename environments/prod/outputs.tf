output "bigquery_dataset_ids" {
  description = "Created BigQuery dataset IDs"
  value       = module.bigquery.dataset_ids
}

output "budget_id" {
  description = "Budget alert ID"
  value       = module.budget_overall.budget_id
}

output "gcs_bucket_names" {
  description = "GCS bucket names"
  value       = module.gcs.bucket_names
}

output "artifact_registry_ids" {
  description = "Artifact Registry repository IDs"
  value       = module.artifact_registry.repository_ids
}

output "service_account_emails" {
  description = "Service account emails"
  value       = module.iam.service_account_emails
}
