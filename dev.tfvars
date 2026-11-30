# Common
project     = "terraform-project"
environment = "dev"

# VPC
vpc_cidr             = "10.0.0.0/16"
availability_zone    = "us-east-1a"
public_subnet_cidr   = "10.0.1.0/24"
private_subnet_cidr  = "10.0.2.0/24"
enable_nat_gateway   = false

# EC2
ami_id        = "ami-053b0d53c279acc90"
instance_type = "t2.micro"

# Security Group
ingress_ports = [22, 80, 443]
egress_ports  = [22, 80, 443]