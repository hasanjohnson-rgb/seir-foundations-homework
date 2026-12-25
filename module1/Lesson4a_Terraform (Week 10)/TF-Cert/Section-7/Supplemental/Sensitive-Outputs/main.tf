resource "random_password" "database" {
  length  = 20
  special = true
}

resource "random_pet" "server" {
  length = 2
}
