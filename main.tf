provider aws{
    region = "us-east-1"
}

module "vpc" {
    source = "./modules/vpc"
}

module "security_group" {
    source = "./modules/security_group"
    vpc_id = module.vpc.vpc_id
    ingress_ports = var.ingress_ports
    egress_ports = var.egress_ports
}

module "resources" {
    source = "./modules/resources"
    ami_id = var.ami_id
    instance_type = var.instance_type
    vpc_security_group_ids = [module.security_group.security_group_id]
    subnet_id = module.vpc.public_subnet_id
}

 terraform {
     backend "s3" {
         bucket         = "aajad6"
         key            = "global/s3/terraform.tfstate"
         region         = "us-east-1"
         dynamodb_table = "terraform-lock-table"
         encrypt        = true
     }
 }