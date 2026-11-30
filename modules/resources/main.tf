resource "aws_instance" "web_server" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = var.vpc_security_group_ids

  iam_instance_profile = var.instance_profile_name
  associate_public_ip_address = true

  tags = {
    Name        = "${var.environment}-${var.project}-web-server"
    Environment = var.environment
    Project     = var.project
  }
}