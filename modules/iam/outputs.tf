output "service_account_emails" {
  description = "Map of service account keys to emails"
  value       = { for k, v in google_service_account.this : k => v.email }
}
