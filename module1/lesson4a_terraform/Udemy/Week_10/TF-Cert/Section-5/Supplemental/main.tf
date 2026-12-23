resource "random_pet" "name" {
  length = var.pet_length
}

resource "random_id" "server" {
  byte_length = 4
}
