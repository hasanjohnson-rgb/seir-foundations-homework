variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
  default     = "bam96"

  validation {
    condition     = length(trimspace(var.vpc_name)) > 0
    error_message = "The VPC name cannot be empty."
  }
}

variable "second_octet" {
  description = "Second octet of the private 10.x.0.0/16 network"
  type        = number
  default     = 195

  validation {
    condition = (
      var.second_octet >= 0 &&
      var.second_octet <= 255 &&
      floor(var.second_octet) == var.second_octet
    )
    error_message = "The second octet must be a whole number from 0 to 255."
  }
}
