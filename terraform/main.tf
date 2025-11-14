provider "aws" {
  region = var.aws_region
}

resource "aws_key_pair" "vapt_key" {
  key_name   = var.key_name
  public_key = file(var.public_key_path)
}

resource "aws_security_group" "vapt_sg" {
  name        = "vapt_playground_sg"
  description = "Allow SSH and app ports from admin IP"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.admin_cidr]
  }

  ingress {
    from_port   = 3000
    to_port     = 3001
    protocol    = "tcp"
    cidr_blocks = [var.admin_cidr]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = [var.admin_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "vapt_instance" {
  ami           = var.ami
  instance_type = var.instance_type
  key_name      = aws_key_pair.vapt_key.key_name
  vpc_security_group_ids = [aws_security_group.vapt_sg.id]

  user_data = file("${path.module}/user_data.sh")

  tags = {
    Name = "vapt-playground"
  }
}

output "instance_ip" {
  value = aws_instance.vapt_instance.public_ip
}
