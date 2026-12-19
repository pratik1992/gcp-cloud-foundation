locals {
  name_prefix = "platform-dev"

  common_labels = {
    environment = "dev"
    managed_by  = "terraform"
    project     = "cloud-foundation"
  }

  common_target_tags = ["web-server"]

  firewall_rule_definitions = {
    http = {
      name_suffix   = "allow-http"
      source_ranges = ["0.0.0.0/0"]
      ports         = ["80"]
    }

    iap_ssh = {
      name_suffix   = "allow-iap-ssh"
      source_ranges = ["35.235.240.0/20"]
      ports         = ["22"]
    }
  }


  firewall_rules = {
    for key, rule in local.firewall_rule_definitions : key => {
      name          = "${local.name_prefix}-${rule.name_suffix}"
      source_ranges = rule.source_ranges
      target_tags   = local.common_target_tags

      allow = [
        {
          protocol = "tcp"
          ports    = rule.ports
        }
      ]
    }
  }
}


module "network" {

  source = "../../modules/network"

  region      = var.region
  vpc_name    = "platform-dev-vpc"
  subnet_name = "platform-dev-subnet"
  subnet_cidr = "10.10.0.0/24"

  firewall_rules = local.firewall_rules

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

  environment = "dev"

  labels = {
    project = "cloud-foundation"
  }
}