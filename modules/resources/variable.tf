variable "ami_id" {
  type        = string
  description = "AMI ID for EC2"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type"
}

variable "subnet_id" {
  type        = string
  description = "Subnet ID where EC2 will be created"
}

variable "vpc_security_group_ids" {
  type        = list(string)
  description = "Security group IDs for EC2"
}

variable "instance_profile_name" {
  type        = string
  description = "IAM instance profile name"
}

variable "environment" {
  type = string
}

variable "project" {
  type = string
}