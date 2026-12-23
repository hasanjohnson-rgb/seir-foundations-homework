output "load_balancer_arn" {
  value = aws_lb.public_load_balancer.arn
}

output "load_balancer_dns" {
  value = aws_lb.public_load_balancer.dns_name
}

output "load_balancer_type" {
  value = aws_lb.public_load_balancer.load_balancer_type
}
