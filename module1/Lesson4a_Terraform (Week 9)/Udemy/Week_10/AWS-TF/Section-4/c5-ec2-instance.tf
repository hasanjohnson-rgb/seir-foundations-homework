resource "aws_instance" "web" {
  ami           = data.aws_ami.amzlinux2023.id
  instance_type = var.instance_type
  key_name      = var.instance_keypair

  user_data = file("${path.module}/app1-install.sh")

  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.vpc_ssh.id,
    aws_security_group.vpc_web.id
  ]

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    volume_type           = "gp3"
    delete_on_termination = true
    encrypted             = true
  }

  tags = {
    Name    = "SEIR-Week10-EC2-Demo"
    Project = "SEIR-Week10"
    Owner   = "Hasan Johnson"
  }
}
