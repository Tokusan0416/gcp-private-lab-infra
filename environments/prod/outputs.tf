output "bigquery_dataset_ids" {
  description = "Created BigQuery dataset IDs"
  value       = module.bigquery.dataset_ids
}

output "budget_id" {
  description = "Budget alert ID"
  value       = module.budget_overall.budget_id
}
