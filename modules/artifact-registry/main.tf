resource "google_artifact_registry_repository" "this" {
  for_each = var.repositories

  project       = var.project_id
  location      = var.location
  repository_id = each.key
  format        = each.value.format
  description   = each.value.description

  labels = var.labels
}
