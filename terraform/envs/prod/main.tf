terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.region
}

# ネットワーク
module "network" {
  source = "../../modules/network"

  region             = var.region
  vpc_name           = var.vpc_name
  vpc_cidr           = var.vpc_cidr
  subnets            = var.subnets
  igw_name           = var.igw_name
  nat_gateways       = var.nat_gateways
  enable_nat_gateway = var.enable_nat_gateway
  nat_gateway_type   = var.nat_gateway_type
  route_tables       = var.route_tables
  default_route_cidr = var.default_route_cidr
  s3_endpoint_type   = var.s3_endpoint_type
  common_tags        = var.common_tags
}

# セキュリティ
module "security" {
  source = "../../modules/security"

  vpc_id               = module.network.vpc_id
  subnet_ids           = module.network.subnet_ids
  security_groups      = var.security_groups
  security_group_rules = var.security_group_rules
  common_tags          = var.common_tags
}
