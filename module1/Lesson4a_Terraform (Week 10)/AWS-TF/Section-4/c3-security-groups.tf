data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "vpc_ssh" {
  name_prefix = "seir-w10-ssh-"
  description = "Allow authorized SSH access"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "SSH from authorized IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.ssh_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "vpc-ssh"
    Project = "SEIR-Week10"
  }
}

resource "aws_security_group" "vpc_web" {
  name_prefix = "seir-w10-web-"
  description = "Allow web traffic"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "vpc-web"
    Project = "SEIR-Week10"
  }
}
