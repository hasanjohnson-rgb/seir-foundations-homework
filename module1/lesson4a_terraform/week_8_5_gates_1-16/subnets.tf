resource "aws_subnet" "public" {
  for_each = local.public_subnets

  vpc_id                  = aws_vpc.balerica.id
  cidr_block              = each.value.cidr
  availability_zone       = each.value.az
  map_public_ip_on_launch = true

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-public-${substr(each.key, -1, 1)}"
    Tier = "public"
  })
}

resource "aws_subnet" "private1" {
  for_each = local.private1_subnets

  vpc_id                  = aws_vpc.balerica.id
  cidr_block              = each.value.cidr
  availability_zone       = each.value.az
  map_public_ip_on_launch = false

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-private1-${substr(each.key, -1, 1)}"
    Tier = "private1"
  })
}

resource "aws_subnet" "private2" {
  for_each = local.private2_subnets

  vpc_id                  = aws_vpc.balerica.id
  cidr_block              = each.value.cidr
  availability_zone       = each.value.az
  map_public_ip_on_launch = false

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-private2-${substr(each.key, -1, 1)}"
    Tier = "private2"
  })
}