output "instance_name" {
  description = "Name of the Compute Engine instance"
  value       = google_compute_instance.this.name
}

output "internal_ip" {
  description = "Private IP address of the instance"
  value       = google_compute_instance.this.network_interface[0].network_ip
}

output "instance_zone" {
  description = "Zone of the Compute Engine instance"
  value       = google_compute_instance.this.zone
}