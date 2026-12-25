output "instance_publicip" {
  description = "EC2 public IP address"
  value       = aws_instance.web.public_ip
}

output "instance_publicdns" {
  description = "EC2 public DNS name"
  value       = aws_instance.web.public_dns
}

output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.web.id
}

output "ami_id" {
  description = "Dynamically selected AMI"
  value       = data.aws_ami.amzlinux2023.id
}

output "website_url" {
  value = "http://${aws_instance.web.public_ip}"
}
