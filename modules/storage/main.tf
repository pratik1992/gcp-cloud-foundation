resource "google_storage_bucket" "this" {
  name          = var.bucket_name
  location      = var.bucket_location
  force_destroy = false

  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"

  versioning {
    enabled = true
  }

  labels = {
    environment = "dev"
    managed_by  = "terraform"
    purpose     = "platform-storage"
  }
}