module "network" {

  source = "../../modules/network"

  region      = var.region
  vpc_name    = "platform-dev-vpc"
  subnet_name = "platform-dev-subnet"
  subnet_cidr = "10.10.0.0/24"
  target_tags = ["web-server"]
}


module "compute" {

  source = "../../modules/compute"

  instance_name         = "platform-dev-web"
  machine_type          = var.machine_type
  zone                  = var.zone
  subnet_id             = module.network.subnet_self_link
  service_account_email = module.iam.service_account_email

  startup_script = <<-EOT
  #!/bin/bash
  set -euo pipefail

  apt-get update
  apt-get install -y nginx

  systemctl enable nginx
  systemctl start nginx

  echo "GCP Cloud Foundation - Nginx Web Server" \
    > /var/www/html/index.html
EOT
}

module "iam" {
  source = "../../modules/iam"
}

module "storage" {
  source = "../../modules/storage"

  bucket_name     = var.bucket_name
  bucket_location = var.bucket_location
}