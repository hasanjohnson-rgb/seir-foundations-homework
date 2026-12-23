output "repository_name" {
  value = github_repository.lab.name
}

output "repository_url" {
  value = github_repository.lab.html_url
}

output "development_branch" {
  value = github_branch.development.branch
}
