provider "aws" {
    region = "us-east-1"
  
}
module "ec2-instance" {
    source = "./modules/ec2-instance"
    ami_value = "ami-0fa3fe0fa7920f68e"
    instance_type_value = "t3.micro"
}
module "s3-bucket" {
    source = "./modules/s3-bucket"
    s3_bucket_name = "jashureddybucket1711"
}
output "public_ip" {
    value = module.ec2-instance.public_ip
}
output "instance-type" {
    value = module.ec2-instance.instance_type
}
output "bucket-name" {
    value = module.s3-bucket.S3_bucket
  
}