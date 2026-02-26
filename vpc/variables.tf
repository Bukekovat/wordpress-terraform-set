variable "allowed_ports" {
    type = map (number)
    default = {
        http = 80
        https = 443
        ssh = 22
        mysql = 3306
    }
} 


variable "cidr_from_internet" {
    default = "0.0.0.0/0"
}

variable "my_ip_cidr" {
    default = "108.216.215.190/32"
}

# AMI variable
variable "ami_id" {
    description = "Amazon Linux 2 AMI ID for us-east-1 region"
    default     = "ami-0f3caa1cf4417e51b"
} 

variable "aws_key_pair"  {
    type = string
    default = "wordpress_key"
}

variable "instance_type" {
    default               = "t3.micro"
}

variable "private_subnet_ids" {
    type = list (string)
    
}