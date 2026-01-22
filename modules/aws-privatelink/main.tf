resource "aws_security_group" "privatelink" {
  name        = "privatelink-endpoints-sg"
  description = "Allow traffic from GCP VPC over VPN"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTPS from GCP"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = var.allowed_cidrs
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "privatelink-endpoints-sg"
  }
}
resource "aws_vpc_endpoint" "bedrock" {
  vpc_id              = var.vpc_id
  service_name        = "com.amazonaws.${var.region}.bedrock"
  vpc_endpoint_type   = "Interface"
  subnet_ids          = var.subnet_ids
  security_group_ids  = [aws_security_group.privatelink.id]
  private_dns_enabled = true

  tags = {
    Name = "bedrock-privatelink"
  }
}
resource "aws_vpc_endpoint" "transcribe" {
  vpc_id              = var.vpc_id
  service_name        = "com.amazonaws.${var.region}.transcribe"
  vpc_endpoint_type   = "Interface"
  subnet_ids          = var.subnet_ids
  security_group_ids  = [aws_security_group.privatelink.id]
  private_dns_enabled = true

  tags = {
    Name = "transcribe-privatelink"
  }
}
