output "vpc_name" {
  value = google_compute_network.this.name
}

output "vpc_self_link" {
  value = google_compute_network.this.self_link
}

output "subnet_name" {
  value = google_compute_subnetwork.private.name
}

output "subnet_cidr" {
  value = google_compute_subnetwork.private.ip_cidr_range
}
