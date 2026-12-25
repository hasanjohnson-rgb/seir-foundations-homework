resource "random_pet" "name" {
  length = var.pet_length
  prefix = var.environment
}
