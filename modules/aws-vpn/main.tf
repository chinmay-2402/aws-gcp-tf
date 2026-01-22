resource "aws_vpn_gateway" "this" {
  vpc_id = var.vpc_id
  amazon_side_asn = var.aws_bgp_asn

  tags = {
    Name = "aws-vgw"
  }
}
resource "aws_customer_gateway" "gcp_1" {
  bgp_asn    = var.gcp_bgp_asn
  ip_address = var.gcp_ha_vpn_public_ip_1
  type       = "ipsec.1"

  tags = {
    Name = "gcp-cgw-1"
  }
}

resource "aws_customer_gateway" "gcp_2" {
  bgp_asn    = var.gcp_bgp_asn
  ip_address = var.gcp_ha_vpn_public_ip_2
  type       = "ipsec.1"

  tags = {
    Name = "gcp-cgw-2"
  }
}
resource "aws_vpn_connection" "vpn_1" {
  vpn_gateway_id      = aws_vpn_gateway.this.id
  customer_gateway_id = aws_customer_gateway.gcp_1.id
  type                = "ipsec.1"
  static_routes_only  = false

  tags = {
    Name = "gcp-aws-vpn-1"
  }
}
resource "aws_vpn_connection" "vpn_2" {
  vpn_gateway_id      = aws_vpn_gateway.this.id
  customer_gateway_id = aws_customer_gateway.gcp_2.id
  type                = "ipsec.1"
  static_routes_only  = false

  tags = {
    Name = "gcp-aws-vpn-2"
  }
}
