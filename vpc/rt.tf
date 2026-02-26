resource "aws_route_table" "wordpress-rt" {
  vpc_id = aws_vpc.my_vpc.id

  route {
    cidr_block = var.cidr_from_internet
    gateway_id = aws_internet_gateway.wordpress_igw.id
  }

  tags = {
    Name = "wordpress-rt"
  }
}

resource "aws_route_table" "private-rt" {
  vpc_id = aws_vpc.my_vpc.id



  tags = {
    Name = "private-rt"
  }
}