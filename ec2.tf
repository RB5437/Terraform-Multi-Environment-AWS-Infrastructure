# Key Pair
resource "aws_key_pair" "name" {
  key_name   = "rbb-terra-key"
  public_key = file("${path.module}/terra-key.pub")
}

# Default VPC
resource "aws_default_vpc" "default" {
}

# Security Group
resource "aws_security_group" "rbb-sg" {
  name        = "allow-ports"
  description = "this SG is to open ports for ec2 instance"

  vpc_id = aws_default_vpc.default.id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "my_ec2" {
  ami           = var.ami_id
  instance_type = var.instance_type

  key_name = aws_key_pair.name.key_name

  security_groups = [
    aws_security_group.rbb-sg.name
  ]

  tags = {
    Name = "terra-automate"
  }
}