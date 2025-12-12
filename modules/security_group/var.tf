variable ingress_ports {
    type = list(number)

}
variable egress_ports {
    type = list(number) 
}

variable "vpc_id" {
  type        = string
  description = "VPC ID to associate with the security group"
}

