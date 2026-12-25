resource "aws_instance" "myec2vm" {
  ami           = "ami-077b05da33b42e8ba"
  instance_type = "t3.micro"

  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.web.id
  ]

  user_data = file("${path.module}/app1-install.sh")

  metadata_options {
    http_tokens = "required"
  }

  root_block_device {
    delete_on_termination = true
  }

  tags = {
    Name = "Udemy-Week9-WebServer"
  }
}
