provider "aws" {
    region = "us-east-1"
  
}
variable "ami_id" {
  description = "The ami for the instance"
  
}
variable "ins_type" {
    description = "The type of instance"
  
}
variable "name" {
    description = "The name for the instance"
}


resource "aws_instance" "Jashu_instance" {
    ami=var.ami_id
    instance_type = var.ins_type
    
    tags = {
      Name = var.name
    }
}