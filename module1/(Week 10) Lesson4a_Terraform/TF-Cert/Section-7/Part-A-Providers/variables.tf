variable "bucket_suffix" {
  description = "Unique suffix for S3 bucket names"
  type        = string
}

variable "buckets_east" {
  type = map(string)

  default = {
    Backup    = "seir-w10-backup-east"
    Terraform = "seir-w10-terraform-east"
  }
}

variable "buckets_west" {
  type = map(string)

  default = {
    Backup    = "seir-w10-backup-west"
    Terraform = "seir-w10-terraform-west"
  }
}
