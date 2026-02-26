resource "aws_key_pair" "wordpress_key" {
  key_name   = "wordpress_key"
  public_key = file ("/Users/tolganayb/Downloads/312.pem.pub")
  tags = {
    name = "wordpress_key"
  }
}