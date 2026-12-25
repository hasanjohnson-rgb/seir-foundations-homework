output "pet_name" {
  description = "Generated environment-specific name"
  value       = random_pet.name.id
}

output "environment" {
  value = var.environment
}
