resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.app1.id

  tags = {
    Name    = "${var.vpc_name}_IG"
    Service = "application1"
    Owner   = "Luke"
    Planet  = "Musafar"
  }
}
