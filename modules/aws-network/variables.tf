variable "region" {
  description = "AWS region"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
}

variable "private_subnets" {
  description = "List of private subnet CIDRs"
  type        = list(string)
}

variable "azs" {
  description = "Availability zones for private subnets"
  type        = list(string)
}
variable "vpn_gateway_id" {
  description = "VGW ID for route propagation"
  type        = string
}
