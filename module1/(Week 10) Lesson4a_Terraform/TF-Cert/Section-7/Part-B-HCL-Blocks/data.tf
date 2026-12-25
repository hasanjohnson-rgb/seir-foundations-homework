data "aws_vpcs" "existing" {}

data "aws_availability_zones" "available" {
  state = "available"
}

data "aws_vpc" "existing" {
  count = length(data.aws_vpcs.existing.ids) > 0 ? 1 : 0
  id    = sort(tolist(data.aws_vpcs.existing.ids))[0]
}
