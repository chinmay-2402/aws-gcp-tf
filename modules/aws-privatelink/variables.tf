variable "region" {
  description = "AWS region"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where endpoints will be created"
  type        = string
}

variable "subnet_ids" {
  description = "Private subnet IDs for interface endpoints"
  type        = list(string)
}

variable "allowed_cidrs" {
  description = "CIDR blocks allowed to access endpoints (GCP VPC CIDR)"
  type        = list(string)
}
