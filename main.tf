terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.27.0"
    }
  }
}

provider "aws" {
  # Configuration options
  region = var.region
}

resource "aws_instance" "myserver" {
  ami = "ami-02b8269d5e85954ef"
  instance_type = "t3.micro"

  tags = {
    Name = "Sampleserver"
  }
}