variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "default"
}

variable "instance_count" {
  description = "Number of instances"
  type        = number
  default     = 2
}

variable "high_availability" {
  description = "Enable high availability"
  type        = bool
  default     = true
}

variable "instance_types" {
  type    = list(string)
  default = ["t3.micro", "t4g.micro"]
}

variable "course_details" {
  type = map(string)

  default = {
    instructor = "Brian"
    course     = "Terraform"
    student    = "Hasan Johnson"
  }
}

variable "availability_zones" {
  type = set(string)

  default = [
    "us-east-1a",
    "us-east-1b",
    "us-east-1a"
  ]
}
