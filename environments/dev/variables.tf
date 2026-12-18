variable "project_id" {
  description = "GCP project ID"
  type        = string
}

variable "region" {
  description = "GCP region for regional resources"
  type        = string
  default     = "asia-south1"
}


variable "zone" {
  description = "GCP zone for zonal resouces"
  type        = string
  default     = "asia-south1-a"
}


variable "machine_type" {
  description = "Compute Engine machine type"
  type        = string
  default     = "e2-micro"
}


variable "bucket_name" {
  description = "Global unique name for the platform storage bucket"
  type        = string
}


variable "bucket_location" {
  description = "Location for the platform storage bucket"
  type        = string
  default     = "ASIA_SOUTH1"
}