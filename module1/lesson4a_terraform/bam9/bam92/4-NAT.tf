# 4-NAT.tf - BAM_9.2
# One Elastic IP and one NAT gateway per AZ.
# COST: Three NAT gateways bill three times the hourly rate.

locals {
  public_subnet_ids = [
    aws_subnet.public-eu-west-1a.id,
    aws_subnet.public-eu-west-1b.id,
    aws_subnet.public-eu-west-1c.id,
  ]

  private_subnet_ids = [
    aws_subnet.private-eu-west-1a.id,
    aws_subnet.private-eu-west-1b.id,
    aws_subnet.private-eu-west-1c.id,
  ]
}

resource "aws_eip" "nat" {
  count  = 3
  domain = "vpc"

  tags = {
    Name  = "nat-${count.index}"
    Owner = "Chewbacca"
  }
}

resource "aws_nat_gateway" "nat" {
  count         = 3
  allocation_id = aws_eip.nat[count.index].id
  subnet_id     = local.public_subnet_ids[count.index]

  tags = {
    Name  = "nat-${count.index}"
    Owner = "Chewbacca"
  }

  depends_on = [aws_internet_gateway.igw]
}
