provider "aws" {
    region = "us-east-1"
  
}
resource "aws_instance" "Jaswanth_Instance" {
    instance_type = "t3.micro"
    ami= "ami-0fa3fe0fa7920f68e"
    tags = {
        Name = "Jaswnath_Instance"

    }
  
}
resource "aws_s3_bucket" "jashu" {
    bucket = "jaswanthsbuckest11234"
}