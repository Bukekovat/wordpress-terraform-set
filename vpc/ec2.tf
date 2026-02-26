resource "aws_instance" "wordpress_ec2" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public-subnet-1.id
  vpc_security_group_ids      = [aws_security_group.wordpress_sg.id]
  key_name                    = aws_key_pair.wordpress_key.key_name
  associate_public_ip_address = true
 

  tags = { 
    Name = "wordpress_ec2"
  }

user_data = <<-EOF
#!/bin/bash
yum update -y
amazon-linux-extras enable php8.0

yum install -y httpd php php-mysqlnd wget unzip

systemctl start httpd
systemctl enable httpd

cd /var/www/html
wget https://wordpress.org/latest.zip
unzip latest.zip
cp -r wordpress/* .

chown -R apache:apache /var/www/html
chmod -R 755 /var/www/html

systemctl restart httpd
EOF


}

