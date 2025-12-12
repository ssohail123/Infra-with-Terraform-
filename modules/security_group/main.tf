resource aws_security_group security_group{
    description = "Example security group"
    vpc_id      = var.vpc_id

   dynamic "ingress" {
        for_each = var.ingress_ports
        content {
            from_port   = ingress.value
            to_port     = ingress.value
            protocol    = "tcp"
            cidr_blocks = ["0.0.0.0/0"]             
            description = "Allow inbound"
        }                   
    }
    dynamic "egress" {
          for_each = var.egress_ports
          content {
                from_port   = egress.value
                to_port     = egress.value
                protocol    = "tcp"
                cidr_blocks = ["0.0.0.0/0"]
                description = "Allow outbound"
          }
    }
}
