terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "ec2demo" {
  ami           = "ami-077b05da33b42e8ba"
  instance_type = "t3.micro"

  associate_public_ip_address = false

  root_block_device {
    delete_on_termination = true
  }

  tags = {
    Name = "Udemy-Week9-EC2-Demo"
  }
}
