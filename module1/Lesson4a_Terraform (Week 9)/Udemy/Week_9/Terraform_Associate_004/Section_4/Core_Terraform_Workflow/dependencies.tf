# Implicit dependency
resource "terraform_data" "database_reference" {
  input = random_pet.db1.id
}

# Explicit dependency
resource "terraform_data" "application" {
  input = "Application configuration"

  depends_on = [
    terraform_data.database_reference
  ]
}
