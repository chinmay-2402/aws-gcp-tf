# ENV
env = "dev"

# ---------- GCP ----------
gcp_project_id  = "my-gcp-project"
gcp_region      = "us-central1"
gcp_vpc_cidr    = "10.10.0.0/16"
gcp_subnet_cidr = "10.10.1.0/24"
gcp_bgp_asn     = 64514

cloudrun_image = "us-docker.pkg.dev/my-gcp-project/app/image:latest"

# ---------- AWS ----------
aws_region = "us-east-1"
aws_vpc_cidr = "10.20.0.0/16"

aws_private_subnets = [
  "10.20.1.0/24",
  "10.20.2.0/24"
]

aws_azs = [
  "us-east-1a",
  "us-east-1b"
]

aws_bgp_asn = 64512
