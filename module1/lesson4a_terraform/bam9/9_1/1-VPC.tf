resource "aws_vpc" "bam9" {
  cidr_block = "10.174.0.0/16"

  tags = {
    Name    = "Balerica"
    Owner   = "Chewbacca"
    Service = "BAM_8.1"
  }
}
