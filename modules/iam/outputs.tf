output "service_account_email" {
  description = "Email address of the web server service account"
  value       = google_service_account.this.email
}

output "service_account_id" {
  description = "Unique ID of the web server service account"
  value       = google_service_account.this.unique_id
}