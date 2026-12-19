resource "google_compute_network" "this" {
  name                    = var.vpc_name
  auto_create_subnetworks = false
  routing_mode            = "REGIONAL"
}


resource "google_compute_subnetwork" "this" {
  name                     = var.subnet_name
  ip_cidr_range            = var.subnet_cidr
  region                   = var.region
  network                  = google_compute_network.this.id
  private_ip_google_access = true
}


resource "google_compute_firewall" "this" {
  for_each = var.firewall_rules

  name          = each.value.name
  network       = google_compute_network.this.id
  source_ranges = each.value.source_ranges
  target_tags   = each.value.target_tags

  direction = "INGRESS"
  priority  = 1000

  dynamic "allow" {
    for_each = each.value.allow
    iterator = rule

    content {
      protocol = rule.value.protocol
      ports    = rule.value.ports
    }
  }
}


resource "google_compute_router" "this" {
  name    = "platform-dev-router"
  region  = var.region
  network = google_compute_network.this.id
}


resource "google_compute_router_nat" "this" {
  name                               = "platform-dev-nat"
  router                             = google_compute_router.this.name
  region                             = var.region
  nat_ip_allocate_option             = "AUTO_ONLY"
  source_subnetwork_ip_ranges_to_nat = "ALL_SUBNETWORKS_ALL_IP_RANGES"

  log_config {
    enable = true
    filter = "ERRORS_ONLY"
  }
}