resource "aws_security_group" "web" {
  name        = "week10-web"
  description = "Sunday class HTTP security group"
  vpc_id      = aws_vpc.app1.id

  ingress {
    description = "HTTP from example CIDR ranges"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["192.0.2.0/24", "198.51.100.0/24"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "Week10-Web"
    Environment = "Learning"
    ManagedBy   = "Terraform"
    Number      = "100"
  }
}
