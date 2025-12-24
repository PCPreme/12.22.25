resource "aws_security_group" "lb_01" {
  name        = "lb_01"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = aws_vpc.tf_vpc_01.id

  tags = {
    Name = "lb_01"
  }
}

resource "aws_security_group" "tg_01" {
  name        = "tg_01"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = aws_vpc.tf_vpc_01.id

  tags = {
    Name = "tg_01"
  }
}


resource "aws_vpc_security_group_ingress_rule" "tg_01_http" {
  description       = "HTTP from anywhere"
  security_group_id = aws_security_group.tg_01.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80

  tags = {
    Name = "HTTP"
  }
}

resource "aws_vpc_security_group_ingress_rule" "lb_01_http" {
  description       = "HTTP from anywhere"
  security_group_id = aws_security_group.lb_01.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80

  tags = {
    Name = "HTTP"
  }
}

resource "aws_vpc_security_group_ingress_rule" "lb_01_https" {
  description       = "HTTPS from anywhere"
  security_group_id = aws_security_group.lb_01.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443

  tags = {
    Name = "HTTPS"
  }
}


resource "aws_vpc_security_group_egress_rule" "tg_01_allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.tg_01.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

resource "aws_vpc_security_group_egress_rule" "lb_01_allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.lb_01.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}