variable "aws_region" { default = "us-east-1" }
variable "ami" { default = "ami-0c02fb55956c7d316" } # ubuntu 20.04 example - verify for your region
variable "instance_type" { default = "t2.micro" }
variable "key_name" { default = "vapt_key" }
variable "public_key_path" { default = "~/.ssh/id_rsa.pub" }
variable "admin_cidr" { default = "YOUR_IP/32" }
