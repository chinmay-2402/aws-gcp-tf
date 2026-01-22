output "ha_vpn_gateway_id" {
  value = google_compute_ha_vpn_gateway.this.id
}

output "cloud_router_name" {
  value = google_compute_router.this.name
}

output "tunnel_1_name" {
  value = google_compute_vpn_tunnel.tunnel_1.name
}

output "tunnel_2_name" {
  value = google_compute_vpn_tunnel.tunnel_2.name
}
