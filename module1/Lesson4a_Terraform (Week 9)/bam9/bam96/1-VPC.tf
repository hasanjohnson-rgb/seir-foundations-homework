resource "aws_vpc" "app1" {
  cidr_block = "10.${var.second_octet}.0.0/16"

  tags = {
    Name    = var.vpc_name
    Service = "application1"
    Owner   = "Chewbacca"
    Planet  = "Mustafar"
  }
}
