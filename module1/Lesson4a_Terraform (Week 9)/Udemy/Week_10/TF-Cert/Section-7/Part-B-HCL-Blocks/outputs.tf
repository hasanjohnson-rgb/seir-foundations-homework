output "environment" {
  value = var.environment
}

output "aws_region" {
  value = var.aws_region
}

output "instance_count" {
  value = var.instance_count
}

output "high_availability" {
  value = var.high_availability
}

output "first_instance_type" {
  value = var.instance_types[0]
}

output "course_details" {
  value = var.course_details
}

output "instructor" {
  value = var.course_details["instructor"]
}

output "unique_availability_zones" {
  value = var.availability_zones
}

output "available_aws_zones" {
  value = data.aws_availability_zones.available.names
}

output "existing_vpc_id" {
  value = try(data.aws_vpc.existing[0].id, null)
}

output "existing_vpc_cidr" {
  value = try(data.aws_vpc.existing[0].cidr_block, null)
}

output "generated_name" {
  value = random_pet.name.id
}

output "formatted_name" {
  value = "SEIR-${random_pet.name.id}"
}
