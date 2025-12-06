provider "aws" {
    region = "us-east-1"
  
}
resource "aws_s3_bucket" "example2" {
    bucket = var.s3_bucket_name
  
}