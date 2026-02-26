resource "aws_security_group" "rds_sg" {
  name        = "rds_sg"
  description = "Allow MySQL access from wordpress_sg"
  vpc_id      = aws_vpc.my_vpc.id

  tags = {
    Name = "rds_sg"
  }

  ingress{
    from_port         = 3306
    to_port           = 3306
    protocol          = "tcp"
    security_groups   = [aws_security_group.wordpress_sg.id]
  }
}
#  resource "aws_vpc_security_group_egress_rule" "from_internet" {
#   security_group_id = aws_security_group.wordpress_sg.id

#   description = "Allow all outbound traffic"
#   ip_protocol = "-1"
#   cidr_ipv4 = var.cidr_from_internet
#   }

