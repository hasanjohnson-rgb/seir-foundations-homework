resource "random_id" "suffix" {
  byte_length = 4
}

resource "github_repository" "lab" {
  name        = "seir-week10-lab-${random_id.suffix.hex}"
  description = "Temporary Terraform training repository"
  visibility  = "private"
  auto_init   = true

  archive_on_destroy = false
}

resource "github_branch" "development" {
  repository    = github_repository.lab.name
  branch        = "development"
  source_branch = github_repository.lab.default_branch
}
