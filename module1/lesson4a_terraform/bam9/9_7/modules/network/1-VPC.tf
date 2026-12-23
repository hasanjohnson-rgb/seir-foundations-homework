resource "aws_vpc" "bam97" {
  cidr_block = "10.197.0.0/16"

  tags = {
    Name    = "bam97"
    Service = "application1"
    Owner   = "Chewbacca"
    Planet  = "Mustafar"
  }
}
