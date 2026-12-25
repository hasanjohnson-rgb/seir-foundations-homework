resource "aws_s3_bucket" "east" {
  for_each = var.buckets_east

  bucket = "${each.value}-${var.bucket_suffix}"

  tags = {
    Name    = each.key
    Region  = "us-east-1"
    Project = "SEIR-Week10"
  }
}

resource "aws_s3_bucket" "west" {
  provider = aws.west
  for_each = var.buckets_west

  bucket = "${each.value}-${var.bucket_suffix}"

  tags = {
    Name    = each.key
    Region  = "us-west-2"
    Project = "SEIR-Week10"
  }
}
