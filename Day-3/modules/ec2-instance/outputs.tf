output "public_ip" {
    value = aws_instance.example1.public_ip
}
output "instance_type" {
    value= aws_instance.example1.instance_type
  
}
