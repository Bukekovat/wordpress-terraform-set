resource "aws_security_group" "wordpress_sg" {
    name        = "wordpress_sg"
  description = "allow HTTP, HTTPS from internet and SSH to my IP only"
  vpc_id      = aws_vpc.my_vpc.id

  tags = {
    Name = "wordpress_sg"
  }
}
  
resource "aws_vpc_security_group_ingress_rule" "allow_HTTP" {
  security_group_id = aws_security_group.wordpress_sg.id
  cidr_ipv4         = var.cidr_from_internet
  from_port         = var.allowed_ports.http
  ip_protocol       = "tcp"
  to_port           = var.allowed_ports.http
}

resource "aws_vpc_security_group_ingress_rule" "allow_HTTPS" {
  security_group_id = aws_security_group.wordpress_sg.id
  cidr_ipv4         = var.cidr_from_internet
  from_port         = var.allowed_ports.https
  ip_protocol       = "tcp"
  to_port           = var.allowed_ports.https
}

resource "aws_vpc_security_group_ingress_rule" "allow_SSH" {
  security_group_id = aws_security_group.wordpress_sg.id
  cidr_ipv4         = var.my_ip_cidr
  ip_protocol       = "tcp"
  from_port         = var.allowed_ports.ssh
  to_port           = var.allowed_ports.ssh
}

resource "aws_vpc_security_group_egress_rule" "anywhere" {
  security_group_id = aws_security_group.wordpress_sg.id

  description = "Allow all outbound traffic"
  ip_protocol = "-1"
   cidr_ipv4 = var.cidr_from_internet
 }