output "bucket_names" {
  description = "Map of bucket keys to names"
  value       = { for k, v in google_storage_bucket.this : k => v.name }
}
