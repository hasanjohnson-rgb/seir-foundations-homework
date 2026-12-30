terraform {
  required_version = ">= 1.15"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    key          = "wk11/bam8/terraform.tfstate"
    region       = "eu-west-1"
    use_lockfile = true
    encrypt      = true
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_vpc" "example" {
  #checkov:skip=CKV2_AWS_11:Temporary training VPC has no workload traffic; flow logging would introduce unnecessary costs.
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "wk11-bam8-THJ"
    Push = "2"
  }
}

# Restrict all traffic through the default security group.
resource "aws_default_security_group" "example" {
  vpc_id = aws_vpc.example.id

  ingress = []
  egress  = []
}
