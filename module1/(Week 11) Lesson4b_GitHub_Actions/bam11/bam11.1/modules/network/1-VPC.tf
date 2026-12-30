resource "aws_vpc" "bam97" {
  cidr_block = "10.197.0.0/16"

  tags = {
    Name    = "wk11-bam1-THJ"
    Service = "application1"
    Owner   = "Chewbacca"
    Planet  = "Mustafar"
  }
}
