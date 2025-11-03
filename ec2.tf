terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 5.65.0"
    }
  }
}

provider "aws" {
  region                   = var.aws_region
  shared_credentials_files = ["../.secrets/credentials"]
  profile                  = "principe-tp3"
}

# Latest Amazon Linux 2
data "aws_ami" "amazon_linux_2" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm*"]
  }
}

# locals to compute defaults that depend on other variables
locals {
  computed_key_name          = var.key_name != "" ? var.key_name : "devops-${var.prenom}"
  computed_security_group_name = var.security_group_name != "" ? var.security_group_name : "devops-${var.prenom}-sg"
  aws_common_tag             = { Name = "ec2-${var.prenom}" }
}

resource "aws_security_group" "allow_http_https" {
  name        = local.computed_security_group_name
  description = "Allow HTTP and HTTPS inbound"

  ingress {
    description = "HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "myec2" {
  ami               = data.aws_ami.amazon_linux_2.id
  instance_type     = var.instance_type
  key_name          = local.computed_key_name
  vpc_security_group_ids = [aws_security_group.allow_http_https.id]

  tags = local.aws_common_tag
}

resource "aws_eip" "public_ip" {
  instance = aws_instance.myec2.id
}
