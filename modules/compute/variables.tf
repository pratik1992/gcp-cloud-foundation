variable "instance_name" {
  description = "Name of the Compute Engine instance"
  type        = string
}

variable "machine_type" {
  description = "Compute Engine machine type"
  type        = string
}

variable "zone" {
  description = "Zone where the instance will run"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID where the instance will be deployed"
  type        = string
}

variable "service_account_email" {
  description = "Service account assigned to the instance"
  type        = string
}

variable "startup_script" {
  description = "Startup script executed when the instance boots"
  type        = string
}