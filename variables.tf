variable "ingress_ports" {
  type = list(number)
  description = "List of ingress ports"
}

variable "egress_ports" {
  type = list(number)
  description = "List of egress ports"
}

variable "ami_id" {
  type = string
  description = "AMI ID for EC2 instance"
}

variable "instance_type" {
  type = string
  description = "Instance type for EC2 instance"
}
