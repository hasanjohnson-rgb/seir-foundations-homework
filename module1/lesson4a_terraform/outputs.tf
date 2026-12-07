output "vpc_id" {
  description = "Terraform-managed Balerica VPC ID"
  value       = aws_vpc.balerica.id
}

output "vpc_cidr" {
  description = "Balerica VPC IPv4 CIDR"
  value       = aws_vpc.balerica.cidr_block
}

output "public_subnet_ids" {
  value = { for az, subnet in aws_subnet.public : az => subnet.id }
}

output "private1_subnet_ids" {
  value = { for az, subnet in aws_subnet.private1 : az => subnet.id }
}

output "private2_subnet_ids" {
  value = { for az, subnet in aws_subnet.private2 : az => subnet.id }
}