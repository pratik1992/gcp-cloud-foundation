variable "region" {
  type = string
}

variable "vpc_name" {
  type = string
}

variable "subnet_name" {
  type = string
}

variable "subnet_cidr" {
  type = string
}

variable "firewall_rules" {
  description = "Ingress firewall rules to create"
  type = map(object({
    name          = string
    source_ranges = list(string)
    target_tags   = list(string)


    allow = list(object({
      protocol = string
      ports    = list(string)
    }))
  }))
}