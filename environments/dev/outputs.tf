// Network

output "vpc_name" {
  description = "Name of the platform VPC"
  value       = module.network.vpc_name
}


output "vpc_id" {
  description = "ID of the platform VPC"
  value       = module.network.vpc_id
}

output "subnet_name" {
  description = "Name of the platform subnet"
  value       = module.network.subnet_name
}


output "subnet_cidr" {
  description = "CIDR range of the platform subnet"
  value       = module.network.subnet_cidr
}


// Compute 

output "web_server_name" {
  description = "Name of the Compute Engine web server"
  value       = module.compute.instance_name
}

output "web_server_internal_ip" {
  description = "Private IP address of the web server"
  value       = module.compute.internal_ip
}

output "web_server_zone" {
  description = "Zone where the web server is deployed"
  value       = module.compute.instance_zone
}


output "storage_bucket_name" {
  description = "Name of the platform storage bucket"
  value       = module.storage.bucket_name
}


output "web_server_service_account" {
  description = "Service account email assigned to the web server"
  value       = module.iam.service_account_email
}