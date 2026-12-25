resource "aws_security_group" "web" {
  name        = "Udemy-Week9-WebServer-SG"
  description = "Temporary Udemy web server access"
  vpc_id      = "vpc-0cd9e08436b9dad73"

  ingress {
    description = "HTTP from student IP only"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["192.0.2.1/32"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
