resource "aws_s3_bucket" "site" {
  bucket_prefix = "seir-w11-site-"
  force_destroy = false

  tags = {
    Name    = "Week11-Static-Website"
    Project = "SEIR-Week11"
  }
}
