# =========================
# GCP NETWORK
# =========================
module "gcp_network" {
  source = "../../modules/gcp-network"

  project_id   = var.gcp_project_id
  region       = var.gcp_region
  subnet_cidr  = var.gcp_subnet_cidr

  allowed_ingress_cidrs = [var.aws_vpc_cidr]
}

# =========================
# AWS NETWORK (base)
# =========================
module "aws_network" {
  source = "../../modules/aws-network"

  region          = var.aws_region
  vpc_cidr        = var.aws_vpc_cidr
  private_subnets = var.aws_private_subnets
  azs             = var.aws_azs

  # temporary placeholder – set after aws_vpn exists
  vpn_gateway_id = module.aws_vpn.vpn_gateway_id
}

# =========================
# AWS VPN (VGW + BGP)
# =========================
module "aws_vpn" {
  source = "../../modules/aws-vpn"

  region      = var.aws_region
  vpc_id      = module.aws_network.vpc_id
  aws_bgp_asn = var.aws_bgp_asn
  gcp_bgp_asn = var.gcp_bgp_asn

  gcp_ha_vpn_public_ip_1 = module.gcp_ha_vpn.ha_vpn_interface_0_ip
  gcp_ha_vpn_public_ip_2 = module.gcp_ha_vpn.ha_vpn_interface_1_ip
}

# =========================
# GCP HA VPN + BGP
# =========================
module "gcp_ha_vpn" {
  source = "../../modules/gcp-ha-vpn"

  project_id = var.gcp_project_id
  region     = var.gcp_region
  network    = module.gcp_network.vpc_self_link

  gcp_bgp_asn = var.gcp_bgp_asn
  peer_asn    = var.aws_bgp_asn

  peer_ip_1 = module.aws_vpn.tunnel1_ip
  peer_ip_2 = module.aws_vpn.tunnel2_ip

  shared_secret_1 = module.aws_vpn.shared_secret_1
  shared_secret_2 = module.aws_vpn.shared_secret_2
}

# =========================
# AWS PRIVATE LINK
# =========================
module "aws_privatelink" {
  source = "../../modules/aws-privatelink"

  region        = var.aws_region
  vpc_id        = module.aws_network.vpc_id
  subnet_ids    = module.aws_network.private_subnet_ids
  allowed_cidrs = [var.gcp_vpc_cidr]
}

# =========================
# CLOUD RUN (PRIVATE)
# =========================
module "cloud_run" {
  source = "../../modules/gcp-cloudrun"

  project_id   = var.gcp_project_id
  region       = var.gcp_region
  service_name = "ai-search-dev"
  image        = var.cloudrun_image

  vpc_network = module.gcp_network.vpc_name
  vpc_subnet  = module.gcp_network.subnet_name

  env_vars = {
    AWS_REGION = var.aws_region
    ENV        = var.env
  }
}
