variable "region" {
  description = "AWS region"
  type        = string
}

variable "vpc_id" {
  description = "AWS VPC ID"
  type        = string
}

variable "aws_bgp_asn" {
  description = "AWS BGP ASN (VGW)"
  type        = number
}

variable "gcp_bgp_asn" {
  description = "GCP BGP ASN"
  type        = number
}

variable "gcp_ha_vpn_public_ip_1" {
  description = "GCP HA VPN interface 0 public IP"
  type        = string
}

variable "gcp_ha_vpn_public_ip_2" {
  description = "GCP HA VPN interface 1 public IP"
  type        = string
}
