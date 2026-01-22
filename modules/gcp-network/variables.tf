variable "project_id" {
  description = "GCP project ID"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
}

variable "vpc_name" {
  description = "VPC name"
  type        = string
  default     = "gcp-vpc"
}

variable "subnet_name" {
  description = "Private subnet name"
  type        = string
  default     = "private-subnet"
}

variable "subnet_cidr" {
  description = "Private subnet CIDR"
  type        = string
}

variable "allowed_ingress_cidrs" {
  description = "CIDRs allowed for internal ingress (e.g. AWS VPC CIDR)"
  type        = list(string)
  default     = []
}
