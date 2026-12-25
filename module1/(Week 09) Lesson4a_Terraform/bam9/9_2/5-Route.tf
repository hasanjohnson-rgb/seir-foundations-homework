# One private route table per availability zone.

resource "aws_route_table" "private" {
  count  = 3
  vpc_id = aws_vpc.app1.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat[count.index].id
  }

  tags = {
    Name  = "private-${count.index}"
    Owner = "Chewbacca"
  }
}

resource "aws_route_table_association" "private" {
  count          = 3
  subnet_id      = local.private_subnet_ids[count.index]
  route_table_id = aws_route_table.private[count.index].id
}

# Public route table.

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.app1.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "public"
  }
}

resource "aws_route_table_association" "public-eu-west-1a" {
  subnet_id      = aws_subnet.public-eu-west-1a.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "public-eu-west-1b" {
  subnet_id      = aws_subnet.public-eu-west-1b.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "public-eu-west-1c" {
  subnet_id      = aws_subnet.public-eu-west-1c.id
  route_table_id = aws_route_table.public.id
}
