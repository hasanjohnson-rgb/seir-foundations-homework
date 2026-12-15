terraform {
  required_providers {
    random = {
      source = "hashicorp/random"
    }
  }
}

# Modify web1 to use three words
resource "random_pet" "web1" {
  length    = 3
  separator = "_"
}

# Preserve web2
resource "random_pet" "web2" {
  length    = 2
  separator = "_"
}

# Create a new database name
resource "random_pet" "db1" {
  length    = 2
  separator = "_"
}
