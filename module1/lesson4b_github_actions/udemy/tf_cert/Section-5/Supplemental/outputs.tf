output "pet_name" {
  value = random_pet.name.id
}

output "server_id" {
  value = random_id.server.hex
}
