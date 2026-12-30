resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.bam97.id

  tags = {
    Name    = "bam97_IG"
    Service = "application1"
    Owner   = "Luke"
    Planet  = "Musafar"
  }
}
