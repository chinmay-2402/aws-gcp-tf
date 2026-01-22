resource "google_compute_network" "this" {
  name                    = var.vpc_name
  project                 = var.project_id
  auto_create_subnetworks = false
}
resource "google_compute_subnetwork" "private" {
  name                     = var.subnet_name
  project                  = var.project_id
  region                   = var.region
  network                  = google_compute_network.this.id
  ip_cidr_range            = var.subnet_cidr
  private_ip_google_access = true
}
resource "google_compute_firewall" "internal" {
  name    = "${var.vpc_name}-internal"
  project = var.project_id
  network = google_compute_network.this.name

  allow {
    protocol = "tcp"
    ports    = ["0-65535"]
  }

  allow {
    protocol = "udp"
    ports    = ["0-65535"]
  }

  source_ranges = concat(
    [var.subnet_cidr],
    var.allowed_ingress_cidrs
  )
}
resource "google_compute_firewall" "icmp" {
  name    = "${var.vpc_name}-icmp"
  project = var.project_id
  network = google_compute_network.this.name

  allow {
    protocol = "icmp"
  }

  source_ranges = concat(
    [var.subnet_cidr],
    var.allowed_ingress_cidrs
  )
}
