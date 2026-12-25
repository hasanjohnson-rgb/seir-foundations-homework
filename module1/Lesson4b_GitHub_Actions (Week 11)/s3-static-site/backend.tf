terraform {
  backend "s3" {
    key          = "module1/lesson4b/s3-static-site/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
