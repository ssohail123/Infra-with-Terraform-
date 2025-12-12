variable ami_id{
    description = "AMI ID for the EC2 instance"
    type        = string
}

variable instance_type{
    description = "Instance type for the EC2 instance"
    type        = string
}

variable "vpc_security_group_ids" {
  type        = list(string)
  description = "List of security group IDs to attach to resources"
}

variable "subnet_id" {
  type        = string
  description = "Subnet ID for the EC2 instance"
}