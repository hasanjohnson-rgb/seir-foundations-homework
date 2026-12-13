resource "aws_security_group" "balerica_app" {
  name        = "${var.project_name}-app-sg"
  description = "Restricted Balerica Bank lab access"
  vpc_id      = aws_vpc.balerica.id

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-app-sg"
  })
}

resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.balerica_app.id
  description       = "SSH from authorized student IPv4"
  cidr_ipv4         = var.allowed_client_cidr
  ip_protocol       = "tcp"
  from_port         = 22
  to_port           = 22
}

resource "aws_vpc_security_group_ingress_rule" "application" {
  security_group_id = aws_security_group.balerica_app.id
  description       = "Balerica Bank from authorized student IPv4"
  cidr_ipv4         = var.allowed_client_cidr
  ip_protocol       = "tcp"
  from_port         = var.application_port
  to_port           = var.application_port
}

resource "aws_vpc_security_group_egress_rule" "ipv4" {
  security_group_id = aws_security_group.balerica_app.id
  description       = "Lab IPv4 outbound access"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}