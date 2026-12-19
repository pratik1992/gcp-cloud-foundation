variable "bucket_name" {
  description = "Name of the platform storage bucket"
  type        = string
}

variable "bucket_location" {
  description = "Location of the platform storage bucket"
  type        = string
}


variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "labels" {
  description = "Additional labels for the bucket"
  type        = map(string)
  default     = {}
}