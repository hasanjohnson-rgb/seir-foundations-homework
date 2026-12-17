output "east_buckets" {
  value = {
    for key, bucket in aws_s3_bucket.east :
    key => bucket.bucket
  }
}

output "west_buckets" {
  value = {
    for key, bucket in aws_s3_bucket.west :
    key => bucket.bucket
  }
}

output "bucket_names" {
  value = concat(
    values(aws_s3_bucket.east)[*].bucket,
    values(aws_s3_bucket.west)[*].bucket
  )
}
