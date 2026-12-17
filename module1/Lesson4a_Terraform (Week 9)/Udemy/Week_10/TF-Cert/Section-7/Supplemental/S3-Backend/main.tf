resource "random_pet" "remote_state_demo" {
  length = 3
}

output "pet_name" {
  value = random_pet.remote_state_demo.id
}
