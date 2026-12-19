locals {
  common_labels = {
    environment = var.environment
    managed_by  = "terraform"
    purpose     = "platform-storage"
  }

  bucket_labels = merge(
    local.common_labels,
    var.labels
  )
}



resource "google_storage_bucket" "this" {
  name          = var.bucket_name
  location      = var.bucket_location
  force_destroy = false

  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"

  versioning {
    enabled = true
  }

  labels = local.bucket_labels
}