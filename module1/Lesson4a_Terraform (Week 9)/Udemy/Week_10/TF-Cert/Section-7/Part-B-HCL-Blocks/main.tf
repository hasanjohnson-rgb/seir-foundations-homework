resource "random_pet" "name" {
  length = var.instance_count
  prefix = var.environment
}
