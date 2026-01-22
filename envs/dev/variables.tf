variable "env" {
  default = "dev"
}

# ---------- GCP ----------
variable "gcp_project_id" {
  type = string
}

variable "gcp_region" {
  type = string
}

variable "gcp_vpc_cidr" {
  type = string
}

variable "gcp_subnet_cidr" {
  type = string
}

variable "gcp_bgp_asn" {
  type = number
}

variable "cloudrun_image" {
  type = string
}

# ---------- AWS ----------
variable "aws_region" {
  type = string
}

variable "aws_vpc_cidr" {
  type = string
}

variable "aws_private_subnets" {
  type = list(string)
}

variable "aws_azs" {
  type = list(string)
}

variable "aws_bgp_asn" {
  type = number
}
