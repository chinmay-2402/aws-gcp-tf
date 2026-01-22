variable "project_id" {
  description = "GCP project ID"
  type        = string
}

variable "region" {
  description = "Region for HA VPN and Cloud Router"
  type        = string
}

variable "network" {
  description = "VPC self link"
  type        = string
}

variable "gcp_bgp_asn" {
  description = "BGP ASN for GCP Cloud Router"
  type        = number
}

variable "peer_asn" {
  description = "BGP ASN for AWS side"
  type        = number
}

variable "peer_ip_1" {
  description = "AWS VPN tunnel 1 outside IP"
  type        = string
}

variable "peer_ip_2" {
  description = "AWS VPN tunnel 2 outside IP"
  type        = string
}

variable "shared_secret_1" {
  description = "Pre-shared key for tunnel 1"
  type        = string
  sensitive   = true
}

variable "shared_secret_2" {
  description = "Pre-shared key for tunnel 2"
  type        = string
  sensitive   = true
}
