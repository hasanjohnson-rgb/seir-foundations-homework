variable "aws_region" {
  description = "AWS region for infrastructure"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "instance_keypair" {
  description = "Existing EC2 key pair"
  type        = string
  default     = "my_vpc"
}

variable "ssh_cidr" {
  description = "Authorized public IPv4 address"
  type        = string

  validation {
    condition     = can(cidrnetmask(var.ssh_cidr)) && endswith(var.ssh_cidr, "/32")
    error_message = "SSH access must use a single IPv4 address with /32."
  }
}
