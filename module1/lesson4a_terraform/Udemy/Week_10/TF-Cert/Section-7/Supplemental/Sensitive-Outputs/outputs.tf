output "server_name" {
  description = "Public server name"
  value       = random_pet.server.id
}

output "database_password" {
  description = "Sensitive database password"
  value       = random_password.database.result
  sensitive   = true
}
