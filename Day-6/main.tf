provider "aws" {
    region = "us-east-1"
  
}
variable "ami" {
    description = "The value for Your workspace"
  
}
variable "name" {
    description = "The name for the instance " 
    type =map(string)

    default = {
      "dev" = "Jashu Dev instance"
      "stage"= "Jashu Stage Instance"
      "prod"= "Jashu Prod Instance"
    } 
       
}
variable "ins_type" {
    description = "The type of the instance that you need"
  
  
}

module "aws_instance" {
    source = "./modules/ec2_instance"
    ami_id = var.ami
    ins_type = var.ins_type
    name = lookup(var.name,terraform.workspace,"No name")
}