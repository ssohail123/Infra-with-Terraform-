
resource "aws_security_group" "security_group" {
  name        = "${var.environment}-${var.project}-sg"
  description = "Example security group"
  vpc_id      = var.vpc_id

  # Inbound Rules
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

  # Outbound Rules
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

  tags = {
    Name        = "${var.environment}-${var.project}-sg"
    Project     = var.project
    Environment = var.environment
  }
}
