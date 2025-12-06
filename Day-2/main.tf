resource "aws_instance" "one" {
    instance_type = "t3.micro"
    ami  = var.ami_id 
}
resource "aws_s3_bucket" "two" {
    bucket = "jashusbucket1711"    
}
resource "aws_dynamodb_table" "terraform_lock" {
    name           = "terraform-lock"
    billing_mode   = "PAY_PER_REQUEST"
    hash_key       = "LockID"

    attribute {
        name = "LockID"
        type = "S"
    }
}