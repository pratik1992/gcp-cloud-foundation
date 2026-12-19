moved {
  from = google_compute_network.platform_vpc
  to   = module.network.google_compute_network.this
}

moved {
  from = google_compute_subnetwork.platform_subnet
  to   = module.network.google_compute_subnetwork.this
}

moved {
  from = google_compute_firewall.allow_http
  to   = module.network.google_compute_firewall.allow_http
}

moved {
  from = google_compute_firewall.allow_iap_ssh
  to   = module.network.google_compute_firewall.allow_iap_ssh
}

moved {
  from = google_compute_router.platform_router
  to   = module.network.google_compute_router.this
}

moved {
  from = google_compute_router_nat.platform_nat
  to   = module.network.google_compute_router_nat.this
}

moved {
  from = google_compute_instance.web_server
  to   = module.compute.google_compute_instance.this
}


moved {
  from = google_service_account.web_server
  to   = module.iam.google_service_account.this
}

moved {
  from = google_storage_bucket.platform_storage
  to   = module.storage.google_storage_bucket.this
}

moved {
  from = module.network.google_compute_firewall.allow_http
  to   = module.network.google_compute_firewall.this["http"]
}

moved {
  from = module.network.google_compute_firewall.allow_iap_ssh
  to   = module.network.google_compute_firewall.this["iap_ssh"]
}