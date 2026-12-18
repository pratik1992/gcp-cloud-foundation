resource "google_service_account" "this" {
  account_id   = "platform-web-server"
  display_name = "Platform Web Server"
  description  = "Identity assigned to the platform web server VM"
}