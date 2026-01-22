resource "google_compute_ha_vpn_gateway" "this" {
  name    = "gcp-ha-vpn"
  project = var.project_id
  region  = var.region
  network = var.network
}
resource "google_compute_router" "this" {
  name    = "gcp-cloud-router"
  project = var.project_id
  region  = var.region
  network = var.network

  bgp {
    asn = var.gcp_bgp_asn
  }
}
resource "google_compute_external_vpn_gateway" "aws" {
  name            = "aws-external-vpn-gateway"
  project         = var.project_id
  redundancy_type = "TWO_IPS_REDUNDANCY"

  interface {
    id         = 0
    ip_address = var.peer_ip_1
  }

  interface {
    id         = 1
    ip_address = var.peer_ip_2
  }
}
resource "google_compute_vpn_tunnel" "tunnel_1" {
  name                            = "gcp-aws-tunnel-1"
  project                         = var.project_id
  region                          = var.region
  vpn_gateway                     = google_compute_ha_vpn_gateway.this.id
  vpn_gateway_interface           = 0
  peer_external_gateway           = google_compute_external_vpn_gateway.aws.id
  peer_external_gateway_interface = 0
  shared_secret                   = var.shared_secret_1
  router                          = google_compute_router.this.id
}
resource "google_compute_vpn_tunnel" "tunnel_2" {
  name                            = "gcp-aws-tunnel-2"
  project                         = var.project_id
  region                          = var.region
  vpn_gateway                     = google_compute_ha_vpn_gateway.this.id
  vpn_gateway_interface           = 1
  peer_external_gateway           = google_compute_external_vpn_gateway.aws.id
  peer_external_gateway_interface = 1
  shared_secret                   = var.shared_secret_2
  router                          = google_compute_router.this.id
}
resource "google_compute_router_interface" "if_1" {
  name       = "if-tunnel-1"
  router     = google_compute_router.this.name
  region     = var.region
  vpn_tunnel = google_compute_vpn_tunnel.tunnel_1.name
}

resource "google_compute_router_peer" "peer_1" {
  name            = "bgp-peer-1"
  router          = google_compute_router.this.name
  region          = var.region
  interface       = google_compute_router_interface.if_1.name
  peer_asn        = var.peer_asn
  advertise_mode  = "DEFAULT"
}
resource "google_compute_router_interface" "if_2" {
  name       = "if-tunnel-2"
  router     = google_compute_router.this.name
  region     = var.region
  vpn_tunnel = google_compute_vpn_tunnel.tunnel_2.name
}

resource "google_compute_router_peer" "peer_2" {
  name            = "bgp-peer-2"
  router          = google_compute_router.this.name
  region          = var.region
  interface       = google_compute_router_interface.if_2.name
  peer_asn        = var.peer_asn
  advertise_mode  = "DEFAULT"
}
