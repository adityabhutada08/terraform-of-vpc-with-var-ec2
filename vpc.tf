terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}


# Create a VPC
resource "aws_vpc" "VPC_example" {
  cidr_block = "10.0.0.0/16"
    tags = {
        Name = "example-vpc"
    }
}


resource "aws_instance" "instance_example" {
  ami           = "ami-005e54dee72cc1d00" # us-west-2
  instance_type = var.index[var.abc]
}


# Configure the AWS Provider 
provider "aws" { 
  region = var.region

}  

variable "region" { default="ap-south-1" }

resource "aws_instance" "myec2" {
  ami = data.aws_ami.mydata.id
  instance_type = "t2.micro"

}



data "aws_ami" "mydata" {
   owners = ["amazon"] 
   most_recent = true 
   filter { 
    name = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"] 
    } 
   } 
   output "instance_ip_addr" { 
    value = aws_instance.myec2.public_ip
     }
