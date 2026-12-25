resource "aws_lb" "public_load_balancer" {
  name_prefix                = "w10nl-"
  internal                   = false
  load_balancer_type         = "network"
  subnets                    = slice(sort(data.aws_subnets.default.ids), 0, 2)
  enable_deletion_protection = false

  tags = {
    Name    = "Week10-Network-Load-Balancer"
    Project = "SEIR-Week10"
    Purpose = "Terraform-Training"
  }
}
