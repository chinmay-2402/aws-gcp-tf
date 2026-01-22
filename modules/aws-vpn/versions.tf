resource "aws_vpn_gateway" "this" {
  vpc_id = var.vpc_id
  amazon_side_asn = var.aws_bgp_asn

  tags = {
    Name = "aws-vgw"
  }
}
