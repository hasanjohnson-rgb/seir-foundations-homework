# moved.tf — BAM_9.1
# The VPC was renamed in code, not replaced in AWS.

moved {
  from = aws_vpc.mine
  to   = aws_vpc.bam9
}
