terraform {
  backend "s3" {
    key          = "wk11/s3-site/terraform.tfstate"
    region       = "eu-west-1"
    encrypt      = true
    use_lockfile = true
  }
}
