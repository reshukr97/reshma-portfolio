
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

# Security group for Jenkins
resource "aws_security_group" "jenkins_sg" {
  name        = "portfolio-jenkins-sg"
  description = "Security group for Jenkins server"

  ingress {
    description = "SSH access from my IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["223.188.164.20/32"]
  }

  ingress {
    description = "Jenkins web access from my IP"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["223.188.164.20/32"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "portfolio-jenkins-sg"
  }
}


data "aws_ssm_parameter" "al2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

# Jenkins EC2 instance
resource "aws_instance" "jenkins_server" {
  ami                  = data.aws_ssm_parameter.al2023.value
  instance_type        = "t3.small"
  key_name             = "portfolio-key-pair"
  iam_instance_profile = aws_iam_instance_profile.jenkins_profile.name

  vpc_security_group_ids = [
    aws_security_group.jenkins_sg.id
  ]

  tags = {
    Name = "Portfolio-Jenkins-Server"
  }
}