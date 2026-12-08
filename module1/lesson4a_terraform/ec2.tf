data "aws_ami" "balerica" {
  owners = ["self"]

  filter {
    name   = "image-id"
    values = [var.balerica_ami_id]
  }
  filter {
    name   = "state"
    values = ["available"]
  }
  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
}

data "aws_key_pair" "student" {
  key_name = var.key_name
}

resource "aws_instance" "balerica_bank" {
  ami                         = data.aws_ami.balerica.id
  instance_type               = var.instance_type
  key_name                    = data.aws_key_pair.student.key_name
  subnet_id                   = aws_subnet.public[var.availability_zones[0]].id
  vpc_security_group_ids      = [aws_security_group.balerica_app.id]
  associate_public_ip_address = true

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  root_block_device {
    encrypted             = true
    delete_on_termination = true
  }

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-bank"
  })

  depends_on = [
    aws_route.public_internet,
    aws_route_table_association.public,
    aws_vpc_security_group_ingress_rule.ssh,
    aws_vpc_security_group_ingress_rule.application,
    aws_vpc_security_group_egress_rule.ipv4
  ]
}