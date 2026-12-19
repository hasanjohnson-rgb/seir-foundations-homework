# Retrieve one subnet's CIDR block.
output "subnet_a_cidr" {
  value = aws_subnet.public-eu-west-1a.cidr_block
}

# Terraform can evaluate arithmetic expressions.
output "arithmetic_example" {
  value = 100 + 20
}

# Retrieve the complete ingress collection.
output "security_group_ingress" {
  value = aws_security_group.web.ingress
}

# Retrieve the complete map of tags.
output "security_group_tags" {
  value = aws_security_group.web.tags
}

# Retrieve individual values from a map.
output "security_group_name_tag" {
  value = aws_security_group.web.tags["Name"]
}

output "security_group_environment_tag" {
  value = aws_security_group.web.tags["Environment"]
}

output "security_group_number_tag" {
  value = aws_security_group.web.tags["Number"]
}

# Retrieve available zones as a list.
output "available_zones" {
  value = data.aws_availability_zones.available.names
}

# Lists begin at index zero.
output "first_availability_zone" {
  value = data.aws_availability_zones.available.names[0]
}

output "second_availability_zone" {
  value = data.aws_availability_zones.available.names[1]
}
