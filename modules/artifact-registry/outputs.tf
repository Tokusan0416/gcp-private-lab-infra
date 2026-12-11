output "repository_ids" {
  description = "Map of repository keys to IDs"
  value       = { for k, v in google_artifact_registry_repository.this : k => v.repository_id }
}
