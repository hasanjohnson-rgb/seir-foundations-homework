provider "random" {}

variable "numOfPets" {
  description = "Number of segments in the pet name"
  type        = number
}

resource "random_pet" "name" {
  length = var.numOfPets
}

output "random_pet_name" {
  value = random_pet.name.id
}
