
# ==========================================
# VPC VARIABLES
# ==========================================

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
}

variable "availability_zone" {
  description = "Availability Zone for the subnets"
  type        = string
}

variable "public_subnet_cidr" {
  description = "Public subnet CIDR block"
  type        = string
}

variable "private_subnet_cidr" {
  description = "Private subnet CIDR block"
  type        = string
}

variable "enable_nat_gateway" {
  description = "Whether to create a NAT Gateway"
  type        = bool
}

# ==========================================
# SECURITY GROUP VARIABLES
# ==========================================

variable "ingress_ports" {
  description = "Inbound TCP ports"
  type        = list(number)
}

variable "egress_ports" {
  description = "Outbound TCP ports"
  type        = list(number)
}

# ==========================================
# EC2 VARIABLES
# ==========================================

variable "ami_id" {
  description = "AMI ID for EC2 instance"
  type        = string
  default     = "ami-05253e540604dbbae"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

# ==========================================
# COMMON VARIABLES
# ==========================================

variable "project" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}
