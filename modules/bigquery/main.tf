resource "google_bigquery_dataset" "this" {
  for_each = var.datasets

  project    = var.project_id
  dataset_id = each.key
  location   = var.location

  description                 = each.value.description
  default_table_expiration_ms = each.value.default_table_expiration_ms

  labels = var.labels
}
