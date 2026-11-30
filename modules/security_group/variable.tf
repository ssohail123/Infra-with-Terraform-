
variable "vpc_id" {
  description = "VPC ID to associate with the security group"
  type        = string
}

variable "ingress_ports" {
  description = "List of inbound TCP ports"
  type        = list(number)
}

variable "egress_ports" {
  description = "List of outbound TCP ports"
  type        = list(number)
}

variable "project" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}
