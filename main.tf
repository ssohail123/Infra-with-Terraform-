
# ==========================================
# AWS PROVIDER
# ==========================================

provider "aws" {
  region = "us-east-1"
}

# ==========================================
# VPC MODULE
# ==========================================

module "vpc" {
  source = "./modules/vpc"

  project              = var.project
  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  availability_zone    = var.availability_zone
  public_subnet_cidr   = var.public_subnet_cidr
  private_subnet_cidr  = var.private_subnet_cidr
  enable_nat_gateway   = var.enable_nat_gateway
}

# ==========================================
# SECURITY GROUP MODULE
# ==========================================

module "security_group" {
  source = "./modules/security_group"

  vpc_id        = module.vpc.vpc_id
  ingress_ports = var.ingress_ports
  egress_ports  = var.egress_ports

  project     = var.project
  environment = var.environment
}
# ==========================================
# IAM MODULE
# ==========================================

module "iam" {
  source = "./modules/iam"

  project     = var.project
  environment = var.environment
}

# ==========================================
# RESOURCES MODULE - EC2
# ==========================================

module "resources" {
  source = "./modules/resources"

  ami_id        = var.ami_id
  instance_type = var.instance_type

  subnet_id = module.vpc.public_subnet_id

  vpc_security_group_ids = [
    module.security_group.security_group_id
  ]

  instance_profile_name = module.iam.instance_profile_name

  project     = var.project
  environment = var.environment
}

terraform {
  backend "s3" {
    bucket       = "ophoidardlreol"
    key          = "dev/terraform.tfstate"
    region       = "eu-north-1"
    encrypt      = true
    use_lockfile = true
  }
}
