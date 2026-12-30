resource "aws_security_group" "a" {
  name   = "wk11-bam2-sg-a"
  vpc_id = aws_vpc.example.id
}

resource "aws_security_group" "b" {
  name   = "wk11-bam2-sg-b"
  vpc_id = aws_vpc.example.id
}

resource "aws_vpc_security_group_ingress_rule" "a" {
  security_group_id            = aws_security_group.a.id
  referenced_security_group_id = aws_security_group.b.id
  ip_protocol                  = "tcp"
  from_port                    = 443
  to_port                      = 443
}

resource "aws_vpc_security_group_ingress_rule" "b" {
  security_group_id            = aws_security_group.b.id
  referenced_security_group_id = aws_security_group.a.id
  ip_protocol                  = "tcp"
  from_port                    = 443
  to_port                      = 443
}
